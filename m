Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8RT5-0000Tz-W0
	for mharc-grub-devel@gnu.org; Mon, 25 Mar 2019 11:24:56 -0400
Received: from eggs.gnu.org ([209.51.188.92]:53934)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h8RT3-0000Rx-3P
	for grub-devel@gnu.org; Mon, 25 Mar 2019 11:24:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h8RSz-0007fZ-6M
	for grub-devel@gnu.org; Mon, 25 Mar 2019 11:24:53 -0400
Received: from mail-ed1-x543.google.com ([2a00:1450:4864:20::543]:44240)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1h8RSx-0007bW-4m
	for grub-devel@gnu.org; Mon, 25 Mar 2019 11:24:49 -0400
Received: by mail-ed1-x543.google.com with SMTP id x10so7855640edh.11
	for <grub-devel@gnu.org>; Mon, 25 Mar 2019 08:24:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=vrs/TYzpHlR1MoWQyyaoYM4ebaSw4XAIo/VciHYSVLM=;
	b=uHXQzDFxWh5dYEM+aW8Oocd6/4YhWCPgA4yaNLY3rl04CQmdsyIql3HI1ZwG7/98nG
	7w9ySo4Xy6kqi7vT6R9TulgO0GQ9W8xQQAALbXUzoPPFASggK16K/eX1l0rwD+vETrCe
	Slf+kBPGmrko6/0qn3ZuuMs5gBhO3vsnuXSlW6e6P9OXRTYTBZ5qSLFRMEpWpYesDUXy
	AKmk9eCCNQb7Qd+LeN1bdvi8KkpCPXQYmwEnJ4kIm7BuSyaKuzPdKcaTjNOTVP3jDHZ/
	D8VR/zsxP0J8zffrNz3hxyF7W1D2zsnco7DMOkO1U0HQkCuYpP9BFVTq8qJxuuI8wgR1
	7f1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=vrs/TYzpHlR1MoWQyyaoYM4ebaSw4XAIo/VciHYSVLM=;
	b=mCLUWAsAax4OWZ/cYgg4ax69+klDg6sgS4SDKCcYj6wBcTGk0XBUR2ZcdTJ6vuLasq
	FuPstZbAqho7WoOW522o+IorjgeJEHPuIr0i2UsrgAyX2qc4Nk4EGA/v2mvWVLh3rf4h
	4YCcz61ysVgHVJy1jK7a6z/JuEs0u8gDWqLbwN6D/R+A5eR9e0QzfXjsNxmrDeOpEved
	OCNbzMKBpAVbsA22vl9l/XjamsncDq7lW33pczKaO/E0/6N+q0DYHEfGgtl/EQh1/Mri
	yhkpXlgChrDOKFSVmiUhNmAzjI7Ja/0iWXOY54VTITGfhkZPNNriu5d+ywfCzjRFEvDi
	FNLw==
X-Gm-Message-State: APjAAAW1NCXf1orBWDV6ifIfNQEYiA6FgTNMegs7vg2BAIaDz6hOnyd2
	hTKYJvLChV+iy+X6gaY9omdrAdxR6MqXM1NNpNE2/xAUfEM=
X-Google-Smtp-Source: APXvYqzD4hpMvVKLtXkKbwKJCC3o2jexpLbmze3BIwXq7vGH5Fl0FWMp23Qr7zDKC/imhezygEGr4bt12zN9ysMGwWg=
X-Received: by 2002:a17:906:90d:: with SMTP id
	i13mr14383574ejd.48.1553527465893; 
	Mon, 25 Mar 2019 08:24:25 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 25 Mar 2019 16:24:14 +0100
Message-ID: <CAEaD8JMTiGFY5o4Oz1yOJXT0S7dZUwNnC6i_onhD+E6J1Mewag@mail.gmail.com>
Subject: [PATCH] configure.ac: Use nostdlib when checking for nostdinc
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::543
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 25 Mar 2019 15:24:54 -0000

From 3269baa84c370e22a1cbda9b8cdeed7906b42631 Mon Sep 17 00:00:00 2001
From: Vladimir Serbinenko <phcoder@google.com>
Date: Mon, 25 Mar 2019 16:09:04 +0100
Subject: [PATCH] configure.ac: Use nostdlib when checking for nostdinc

With clang nostdinc behaviour is influenced by nostdlib. Since we
always add nostdlib, add it in test as well

Signed-off-by: Vladimir Serbinenko <phcoder@google.com>
---
 configure.ac | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/configure.ac b/configure.ac
index 05d040cd6..2f53a5683 100644
--- a/configure.ac
+++ b/configure.ac
@@ -1395,7 +1395,7 @@ AC_SUBST(TARGET_NMFLAGS_DEFINED_ONLY)
 if test "$platform" != emu; then
 AC_CACHE_CHECK([whether -nostdinc -isystem works], [grub_cv_cc_isystem], [
   SAVED_CPPFLAGS="$CPPFLAGS"
-  CPPFLAGS="$TARGET_CPPFLAGS -nostdinc -isystem `$TARGET_CC
-print-file-name=include`"
+  CPPFLAGS="$TARGET_CPPFLAGS -nostdlib -nostdinc -isystem `$TARGET_CC
-print-file-name=include`"
   AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[#include <stdarg.h>
 #include <stddef.h>
 int va_arg_func (int fixed, va_list args);]], [[]])],
-- 
2.11.0


-- 
Regards
Vladimir 'phcoder' Serbinenko

