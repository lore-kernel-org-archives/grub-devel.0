Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gP6Cs-0005ZQ-5p
	for mharc-grub-devel@gnu.org; Tue, 20 Nov 2018 08:36:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44742)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lee.jones@linaro.org>) id 1gP3Yj-0003Sv-1T
	for grub-devel@gnu.org; Tue, 20 Nov 2018 05:47:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lee.jones@linaro.org>) id 1gP3Yc-0002La-8J
	for grub-devel@gnu.org; Tue, 20 Nov 2018 05:47:07 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331]:36259)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <lee.jones@linaro.org>)
	id 1gP3Ya-0002IE-GM
	for grub-devel@gnu.org; Tue, 20 Nov 2018 05:47:01 -0500
Received: by mail-wm1-x331.google.com with SMTP id s11so1698116wmh.1
	for <grub-devel@gnu.org>; Tue, 20 Nov 2018 02:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:content-transfer-encoding:in-reply-to
	:user-agent; bh=6CDrSXWEHMznZF6RdrHRd+LNPD4KHNke2WZJ7PIJ9kA=;
	b=gL9D1AF/j+p+DGKJipmiL8Oho7CIU2CFHR771m+FXlddne5CTWZx05ddJ9dA852SOc
	aTZFDXC9pK2NM2nrA58CYISTfoJ+KzwIEsVTf5R6E6GK6c2BoFl9iarIWVFUdGCL6ulU
	1QOmLZcpxiHVplwRWfkVCYJICMtxVa4EliEgQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=6CDrSXWEHMznZF6RdrHRd+LNPD4KHNke2WZJ7PIJ9kA=;
	b=NWn0lwUK2OzVIB+S6DpnZ0fLEH+HcBtgZGOgGm/yEOBrZdjYOyseT+AX89088SAZRX
	k+PpakP4EHo1Qz8DSuvXwy4JVODVmHhwDa9+fl1SfJwYVm7VVix9xQV1YIhjRdpUeoLC
	OkfA0+hGfgYTeNwntMuDFFElkbvHiM18QHZlWInkHy2iASo+rzlZu2H0suZa2dvbTf9O
	Pox/q26cVXntQSAP+TwB44ndUBvcezLfwWK5J3Sa/3OnkQNd4/Z4v+S/ioQqjACJEb4w
	p3lGtR1CrHIt45g4FSmnsdyBlzmAIkGVmzSv4qRIXZNKghfWo/v/Su37NtGo1dLQ2pis
	Aruw==
X-Gm-Message-State: AA+aEWb1hCSYfmWiRI3+WQRf6e1Oaqv4GSMk7lgn/nU2WvFTGdAxAkPC
	KrLADIzH2QusIIXXOio+cP9Tbw==
X-Google-Smtp-Source: AJdET5exfdtPGFDlxT/PRu01f68Wtc+uSTn0DDiIWoRs3HDw1JqUPInf4xhTWh2NbaWdYb7urBHokg==
X-Received: by 2002:a1c:b7c1:: with SMTP id
	h184-v6mr1696130wmf.33.1542710819141; 
	Tue, 20 Nov 2018 02:46:59 -0800 (PST)
Received: from dell ([2.31.167.205]) by smtp.gmail.com with ESMTPSA id
	m65sm16327802wmb.4.2018.11.20.02.46.58
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Tue, 20 Nov 2018 02:46:58 -0800 (PST)
Date: Tue, 20 Nov 2018 10:46:56 +0000
From: Lee Jones <lee.jones@linaro.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Fu Wei Fu <fu.wei@linaro.org>, Leif Lindholm <leif.lindholm@linaro.org>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	Julien Grall <julien.grall@arm.com>
Subject: arm64/xen: Fix implicit =?utf-8?Q?declarat?=
	=?utf-8?Q?ion_of_function_=E2=80=98grub=5Ffile=5Ffilter=5Fdisable=5Fcompr?=
	=?utf-8?Q?ession?=
Message-ID: <20181120104656.GN3513@dell>
References: <20181114192919.24655-1-leif.lindholm@linaro.org>
	<CADyBb7uFY5dmc8buKtR9P530FxcNkAREB6RsouPRD5TYxz8TCg@mail.gmail.com>
	<20181116140737.wuox7v63y6lt2ymt@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20181116140737.wuox7v63y6lt2ymt@tomti.i.net-space.pl>
User-Agent: Mutt/1.9.4 (2018-02-28)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::331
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
X-List-Received-Date: Tue, 20 Nov 2018 10:47:09 -0000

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
index 33a855df4..5820412e8 100644
--- a/grub-core/loader/arm64/xen_boot.c
+++ b/grub-core/loader/arm64/xen_boot.c
@@ -391,7 +391,6 @@ grub_cmd_xen_module (grub_command_t cmd __attribute__((unused)),
 
   struct xen_boot_binary *module = NULL;
   grub_file_t file = 0;
-  int nounzip = 0;
 
   if (!argc)
     {
@@ -399,13 +398,6 @@ grub_cmd_xen_module (grub_command_t cmd __attribute__((unused)),
       goto fail;
     }
 
-  if (grub_strcmp (argv[0], "--nounzip") == 0)
-    {
-      argv++;
-      argc--;
-      nounzip = 1;
-    }
-
   if (!argc)
     {
       grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
@@ -429,8 +421,6 @@ grub_cmd_xen_module (grub_command_t cmd __attribute__((unused)),
 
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

