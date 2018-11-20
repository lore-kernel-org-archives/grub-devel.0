Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gP6Cv-0005aY-Jy
	for mharc-grub-devel@gnu.org; Tue, 20 Nov 2018 08:36:49 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32903)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lee.jones@linaro.org>) id 1gP4MN-00066q-FY
	for grub-devel@gnu.org; Tue, 20 Nov 2018 06:38:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lee.jones@linaro.org>) id 1gP4MI-0006LV-Om
	for grub-devel@gnu.org; Tue, 20 Nov 2018 06:38:27 -0500
Received: from mail-wm1-x341.google.com ([2a00:1450:4864:20::341]:36494)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <lee.jones@linaro.org>)
	id 1gP4MI-0006L6-If
	for grub-devel@gnu.org; Tue, 20 Nov 2018 06:38:22 -0500
Received: by mail-wm1-x341.google.com with SMTP id s11so1881684wmh.1
	for <grub-devel@gnu.org>; Tue, 20 Nov 2018 03:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:content-transfer-encoding:in-reply-to
	:user-agent; bh=BJSy5MrWtbeK3+2xbAzIuZumWvl1fun3O5P/OWzS9us=;
	b=Ixdk5ty/PeaWrr/y+nv4XFdx1zPwOh7xgNDdsImgvFD+4NUxfiUcoK/XDwI0PU84wj
	FoKXxmCv7GR3N9mLKKjNIAesSwIchx0NYtPUSPyRfyck1yjQTu8GH0oRbtLe+WrTs46t
	Wd4sF8V0SoBrJCH+CQti05XDcTsXVFK9WkQq8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=BJSy5MrWtbeK3+2xbAzIuZumWvl1fun3O5P/OWzS9us=;
	b=NMeWaeARtGESGa1FrWMSRysIgg+kKoF4iLwfZyNmyX8VIu3wV1MlPaZgpQD5GU4SjC
	Ty2n19POvopW47Vs9bnV9BAKkLFNRJCb9n9O4i7i0td71qozzdy5egT5twfGz6O2hF9f
	kx8KkK61hdGJKEochNzIO9mOT1VfHEC5SRcd4ye93kNXC3pJkksyALHZffcnBzi25ZgO
	9hyvAwoeFV+GwEgvhpL/E/NR/NBCs2fudk/8T82eLXfvZ/OsEs0X108UsvDZ7xgYY3YR
	HlJSvNOK+6KhOGei13aiy++fKNDuTpMq3AFwwUBFb99Zt8xpifOs8yLFq7wT8Yu1BrKE
	Om5Q==
X-Gm-Message-State: AGRZ1gIZI1R0sR5OKoBaEGTPvbKxKnXkdZO2TxFhAr8/NZ/h4o7nTTUe
	mnJ9fGjsIiRCAHG5+G2ds//qcQ==
X-Google-Smtp-Source: AFSGD/XkTWHrD1ahG6qbQgQ307lt4cqF/c13NRLvmymDPoO8GaSX310fueYqnKqWUSx6Wy/qhhYfWw==
X-Received: by 2002:a1c:7ec9:: with SMTP id
	z192-v6mr1803173wmc.43.1542713901403; 
	Tue, 20 Nov 2018 03:38:21 -0800 (PST)
Received: from dell ([2.31.167.205]) by smtp.gmail.com with ESMTPSA id
	y34sm25978047wrd.68.2018.11.20.03.38.20
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Tue, 20 Nov 2018 03:38:20 -0800 (PST)
Date: Tue, 20 Nov 2018 11:38:19 +0000
From: Lee Jones <lee.jones@linaro.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Fu Wei Fu <fu.wei@linaro.org>, Leif Lindholm <leif.lindholm@linaro.org>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	Julien Grall <julien.grall@arm.com>
Subject: [PATCH v2] arm64/xen: Fix =?utf-8?Q?implic?=
	=?utf-8?Q?it_declaration_of_function_=E2=80=98grub=5Ffile=5Ffilter=5Fdisa?=
	=?utf-8?Q?ble=5Fcompression?=
Message-ID: <20181120113819.GS3513@dell>
References: <20181114192919.24655-1-leif.lindholm@linaro.org>
	<CADyBb7uFY5dmc8buKtR9P530FxcNkAREB6RsouPRD5TYxz8TCg@mail.gmail.com>
	<20181116140737.wuox7v63y6lt2ymt@tomti.i.net-space.pl>
	<20181120104656.GN3513@dell>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20181120104656.GN3513@dell>
User-Agent: Mutt/1.9.4 (2018-02-28)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::341
X-Mailman-Approved-At: Tue, 20 Nov 2018 08:36:40 -0500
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
X-List-Received-Date: Tue, 20 Nov 2018 11:38:28 -0000

From: Lee Jones <lee.jones@linaro.org>

arm64/xen: Fix implicit declaration of function ‘grub_file_filter_disable_compression
    
Without this fix, building xen_boot.c omits:
    
loader/arm64/xen_boot.c:433:5: error: implicit declaration of function ‘grub_file_filter_disable_compression’; did you mean ‘grub_file_filter_unregister’? [-Werror=implicit-function-declaration]
     grub_file_filter_disable_compression ();
     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     grub_file_filter_unregister
loader/arm64/xen_boot.c:433:5: error: nested extern declaration of ‘grub_file_filter_disable_compression’ [-Werror=nested-externs]
    
Signed-off-by: Lee Jones <lee.jones@linaro.org>

diff --git a/grub-core/loader/arm64/xen_boot.c b/grub-core/loader/arm64/xen_boot.c
index 33a855df4..117293fb9 100644
--- a/grub-core/loader/arm64/xen_boot.c
+++ b/grub-core/loader/arm64/xen_boot.c
@@ -391,7 +391,6 @@ grub_cmd_xen_module (grub_command_t cmd __attribute__((unused)),
 
   struct xen_boot_binary *module = NULL;
   grub_file_t file = 0;
-  int nounzip = 0;
 
   if (!argc)
     {
@@ -403,7 +402,6 @@ grub_cmd_xen_module (grub_command_t cmd __attribute__((unused)),
     {
       argv++;
       argc--;
-      nounzip = 1;
     }
 
   if (!argc)
@@ -429,8 +427,6 @@ grub_cmd_xen_module (grub_command_t cmd __attribute__((unused)),
 
   grub_dprintf ("xen_loader", "Init module and node info\n");
 
-  if (nounzip)
-    grub_file_filter_disable_compression ();
   file = grub_file_open (argv[0]);
   if (!file)
     goto fail;
diff --git a/grub-core/osdep/generic/blocklist.c b/grub-core/osdep/generic/blocklist.c
index 74024fd06..63e0aed35 100644
--- a/grub-core/osdep/generic/blocklist.c
+++ b/grub-core/osdep/generic/blocklist.c
@@ -59,7 +59,6 @@ grub_install_get_blocklist (grub_device_t root_dev,
 
       grub_disk_cache_invalidate_all ();
 
-      grub_file_filter_disable_compression ();
       file = grub_file_open (core_path_dev);
       if (file)
 	{
@@ -117,7 +116,6 @@ grub_install_get_blocklist (grub_device_t root_dev,
 
   grub_file_t file;
   /* Now read the core image to determine where the sectors are.  */
-  grub_file_filter_disable_compression ();
   file = grub_file_open (core_path_dev);
   if (! file)
     grub_util_error ("%s", grub_errmsg);

