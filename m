Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OpiND-0001Wp-7y
	for mharc-grub-devel@gnu.org; Sun, 29 Aug 2010 09:56:39 -0400
Received: from [140.186.70.92] (port=37734 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OpiNA-0001WM-Qg
	for grub-devel@gnu.org; Sun, 29 Aug 2010 09:56:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OpiN9-0000Cw-Nu
	for grub-devel@gnu.org; Sun, 29 Aug 2010 09:56:36 -0400
Received: from mail-ey0-f169.google.com ([209.85.215.169]:47906)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OpiN9-0000Cp-Jo
	for grub-devel@gnu.org; Sun, 29 Aug 2010 09:56:35 -0400
Received: by eyh5 with SMTP id 5so2930763eyh.0
	for <grub-devel@gnu.org>; Sun, 29 Aug 2010 06:56:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=OA2+qVEoiw4kpG20FaVGBJHqHXh7sVlbEqB8vq3PUlU=;
	b=VkxLamqXIV70HGSR/hAT2iyTIMkIIWdjSynoYTfcgdGDsWWGFvVJ0YoJgtoVPU7hW6
	aR+ufiaZGbfjsm8fms6jerCYWPSiMOBU3sCWk9bhL1XIF7vtBpVyEqfbJPywGgH2lsHi
	l3OaHzNlTg5qoKjOm9/31JddbbRN2OtLN92/A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=ZSWLUO6Ux3f2DcwDB8pmr1Kv1a9oek5vx+vSXhtF5fEDzmPYNxvCJ+QMMAjiV2sJh4
	//jKSaP4O4viwqsg0qat3vY4zrYtDj7w8qiv6fuPF/EX1mGtgYqU9UANlGvj5Lgy/qI/
	VXNxBnL4IcRhd6m5Mnw5C69II5sNLTsun3I3k=
MIME-Version: 1.0
Received: by 10.213.7.7 with SMTP id b7mr6053524ebb.30.1283090193848; Sun, 29
	Aug 2010 06:56:33 -0700 (PDT)
Received: by 10.14.119.144 with HTTP; Sun, 29 Aug 2010 06:56:33 -0700 (PDT)
In-Reply-To: <AANLkTinz2PEyHAsLZuFCY35-VzL1tYswijd=7DWs0tn7@mail.gmail.com>
References: <AANLkTinz2PEyHAsLZuFCY35-VzL1tYswijd=7DWs0tn7@mail.gmail.com>
Date: Sun, 29 Aug 2010 19:26:33 +0530
Message-ID: <AANLkTimQX+z2G8Z41Y3SXq_18OBi3Kra9b8NKRusvsSt@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Build system improvements
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 29 Aug 2010 13:56:38 -0000

Below are the build times gathered using "time make" command,  for
i386-pc platform on two different machines.  Summary is, these
improvements reduce build time up to 10 seconds.


* On 32-bit Intel Core Duo 2GHz with 2GB RAM

mainline:
  real    2m49.117s
  user    2m23.681s
  sys     0m30.058s

with-improvements:
  real    2m39.834s
  user    2m15.704s
  sys     0m26.222s

* On 64-bit AMD Dual Core 1.7GHz with 2GB RAM

mainline:
  real	2m36.829s
  user	1m31.506s
  sys	1m9.220s

with-improvements:
  real	2m23.771s
  user	1m25.109s
  sys	1m0.692s



-- 
bvk.chaitanya

