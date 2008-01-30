Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKA0V-0007TY-Bn
	for mharc-grub-devel@gnu.org; Wed, 30 Jan 2008 05:17:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKA0S-0007S3-Sv
	for grub-devel@gnu.org; Wed, 30 Jan 2008 05:17:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKA0R-0007QR-7c
	for grub-devel@gnu.org; Wed, 30 Jan 2008 05:17:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKA0Q-0007Q2-PX
	for grub-devel@gnu.org; Wed, 30 Jan 2008 05:17:22 -0500
Received: from py-out-1112.google.com ([64.233.166.180])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JKA0Q-0007sw-A8
	for grub-devel@gnu.org; Wed, 30 Jan 2008 05:17:22 -0500
Received: by py-out-1112.google.com with SMTP id u52so222260pyb.1
	for <grub-devel@gnu.org>; Wed, 30 Jan 2008 02:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=n4T2xKK+Syt06OpPxaOLcWQjyYbO265T0GwuhyDtcXM=;
	b=ADLq8yQey0dPaCftJkFP2Ni3stC4oFAh+pNcchqLaJzUoV4VUpiSfdhx+9/gPRiq1yKAARS+1QGx39Yk84ffmJCXeB7mA4wnUwmEodp8aZkrlrENuJCS++Eq/WJsISIytXZttbWkBV6O0me7l0/tl5jd3l0ySfjS8a5bltpq4tk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=uF/nPTbAOyWVaPccorByVe9CCsDDnMb1lxRHY9/7+8xMmifUHQg3dLyfNLQrm636Z+MfzIROinu6hAd8WqwrAX5wrS3VDIKCTGGRJ/ad+HM5euPoP4l6A/2IOTgIsiDK6WCVakI9gZBuLwV1Y2mZJqElXqbnLF0Gd2+L3MLU/H8=
Received: by 10.110.32.9 with SMTP id f9mr14604tif.32.1201688238961;
	Wed, 30 Jan 2008 02:17:18 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Wed, 30 Jan 2008 02:17:18 -0800 (PST)
Message-ID: <ca0f59980801300217n748009abvfe4d3327c9f93136@mail.gmail.com>
Date: Wed, 30 Jan 2008 18:17:18 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980801292311q4240d378ue86399033f1d3a1f@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080129122733.GA24823@thorin>
	<20080129144733.GF18831@tufnell.london.poggs.net>
	<20080129151529.GB3869@thorin>
	<20080129155021.GG18831@tufnell.london.poggs.net>
	<20080129183005.GC12993@thorin> <479F8A02.9050901@poggs.co.uk>
	<20080129212257.GA4487@thorin> <479F9B60.1080509@poggs.co.uk>
	<20080129213911.GA4954@thorin>
	<ca0f59980801292311q4240d378ue86399033f1d3a1f@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub2 resets machine when reading from an xfs filesystem
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 30 Jan 2008 10:17:25 -0000

I figure it out, the problem is caused by nested function:

int call_hook (grub_uint64_t ino, char *filename)

it would take 3 registry to pass the parameter ! (2 for ino), so %ecx
will be overwritten agian.

NESTED_FUNC_ATTR doesn't help, because there is only 2 parameters
here, so you need to use  __attribute__ ((regparm (1))) explicitly.

diff --git a/fs/xfs.c b/fs/xfs.c
index b3154c7..0e5f323 100644
--- a/fs/xfs.c
+++ b/fs/xfs.c
@@ -306,9 +306,9 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,
 				grub_fshelp_node_t node))
 {
   struct grub_fshelp_node *diro = (struct grub_fshelp_node *) dir;
-  auto int call_hook (grub_uint64_t ino, char *filename);
+  auto int __attribute__ ((regparm(1))) call_hook (grub_uint64_t ino,
char *filename);

-  int call_hook (grub_uint64_t ino, char *filename)
+  int __attribute__ ((regparm(1))) call_hook (grub_uint64_t ino, char
*filename)
     {
       struct grub_fshelp_node *fdiro;


-- 
Bean


