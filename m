Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VqPOA-0003wQ-69
	for mharc-grub-devel@gnu.org; Tue, 10 Dec 2013 10:38:22 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36723)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VqPO2-0003uU-Az
	for grub-devel@gnu.org; Tue, 10 Dec 2013 10:38:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VqPNw-0001uZ-93
	for grub-devel@gnu.org; Tue, 10 Dec 2013 10:38:14 -0500
Received: from mail-qc0-f175.google.com ([209.85.216.175]:52977)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VqPNw-0001uU-5U
	for grub-devel@gnu.org; Tue, 10 Dec 2013 10:38:08 -0500
Received: by mail-qc0-f175.google.com with SMTP id e9so3896790qcy.6
	for <grub-devel@gnu.org>; Tue, 10 Dec 2013 07:38:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:mime-version
	:content-type:content-disposition:user-agent;
	bh=jhV/p8bKsLo5HxrVDdDxotMNyuSsYaiiWFinMF6V1es=;
	b=E7dSFqtVyI3xKMXkDEc0cil3B6ibZBVfjK0xysModF1IHWcJMM55SJl5cLBUKIsgL2
	rqyYY7SSzLqzPsCO9QP5LeLmPgq1NuyToWrV8f/b7gU0JK06w4sCRaG1d+iRA0WqXH7s
	TGU8sst1ZJ3Vi8sQz2FTimz8iFFBjZG391xNy9x0ixKBzggSabv0Ox1yUQZT/lYtX0cD
	WlBo4WxLC/CLQsiTEBpNRborfJO9PC8HIyfQDOUxDNvUgwQHKoZASoQiQBs/kNO0o3OI
	W9NsP44zBbtVatsnNc/qu7oQpOwCTk0GP6EWm48hg6jw8FBD2X5xoaeIiG2YOdGqK5uF
	XH9A==
X-Gm-Message-State: ALoCoQlnatEiL5eJ5LbyEdM7TzOxInzRkF27oJOIyP371gHdPtkQSy0Bnc2zu5mhb4xa+IpYXmtu
X-Received: by 10.224.114.144 with SMTP id e16mr45161807qaq.30.1386689887683; 
	Tue, 10 Dec 2013 07:38:07 -0800 (PST)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPSA id r5sm47248617qaj.13.2013.12.10.07.38.06
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Tue, 10 Dec 2013 07:38:07 -0800 (PST)
Date: Tue, 10 Dec 2013 16:38:23 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Subject: memcpy() in lib/fdt.c
Message-ID: <20131210153823.GG22356@rocoto.smurfnet.nu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.216.175
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 10 Dec 2013 15:38:20 -0000

Hi,

There is a typo in fdt.c, invoking memcpy() rather than grub_memcpy().
Suggested trivial fix:

diff --git a/grub-core/lib/fdt.c b/grub-core/lib/fdt.c
index 9c886fc..9f34dc7 100644
--- a/grub-core/lib/fdt.c
+++ b/grub-core/lib/fdt.c
@@ -219,8 +219,8 @@ static int rearrange_blocks (void *fdt, unsigned int clearan
   grub_fdt_set_off_dt_strings (fdt, off_dt_strings);
 
   /* Copy reordered blocks back to fdt. */
-  memcpy (fdt_ptr + off_mem_rsvmap, tmp_fdt + off_mem_rsvmap,
-         grub_fdt_get_totalsize (fdt) - off_mem_rsvmap);
+  grub_memcpy (fdt_ptr + off_mem_rsvmap, tmp_fdt + off_mem_rsvmap,
+               grub_fdt_get_totalsize (fdt) - off_mem_rsvmap);
 
   grub_free(tmp_fdt);
   return 0;


