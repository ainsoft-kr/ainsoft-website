WEB_BUILD_BASE_HREF ?= /

.PHONY: help analyze test web-build

help:
	@echo "Usage:"
	@echo "  make analyze"
	@echo "  make test"
	@echo "  make web-run [WEB_RUN_PORT=<port>]"
	@echo "  make web-build [WEB_BUILD_BASE_HREF=/your-path/]"
	@echo ""
	@echo "Examples:"
	@echo "  make analyze"
	@echo "    - Flutter 정적 분석(flutter analyze)을 실행합니다."
	@echo "  make test"
	@echo "    - Flutter 테스트(flutter test)를 실행합니다."
	@echo "  make web-run"
	@echo "    - Flutter web 개발 서버를 실행하고 브라우저에서 접근할 수 있는 URL을 제공합니다."
	@echo "  make web-build"
	@echo "    - 배포용 Flutter web 정적 파일을 build/web 에 생성합니다."
	@echo "  make web-build WEB_BUILD_BASE_HREF=/corp/"
	@echo "    - 서브 경로 배포용 base href 를 반영해 build/web 을 생성합니다."

analyze:
	flutter analyze

test:
	flutter test

web-build:
	@set -eu; \
	echo "Building Flutter web app"; \
	echo "  base href: $(WEB_BUILD_BASE_HREF)"; \
	flutter build web --release --base-href "$(WEB_BUILD_BASE_HREF)"; \
	echo "Build output: $(CURDIR)/build/web"

include mk/e2e.mk
