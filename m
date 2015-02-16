Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YNG3Z-0005Lt-Td
	for mharc-grub-devel@gnu.org; Mon, 16 Feb 2015 02:25:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40189)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1YNG3X-0005Lk-8f
	for grub-devel@gnu.org; Mon, 16 Feb 2015 02:25:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1YNG3S-0007Cy-9k
	for grub-devel@gnu.org; Mon, 16 Feb 2015 02:25:23 -0500
Received: from mail-lb0-x22b.google.com ([2a00:1450:4010:c04::22b]:33772)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1YNG3S-0007Cp-0r
	for grub-devel@gnu.org; Mon, 16 Feb 2015 02:25:18 -0500
Received: by mail-lb0-f171.google.com with SMTP id b6so25411655lbj.2
	for <grub-devel@gnu.org>; Sun, 15 Feb 2015 23:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=6v3weMN7Iq+JEhdadCvrfATbozPH7v9OGoTcLNLvatw=;
	b=TvGAkJw5Ew+yZvnPMQaKCMfsK5BrPwfAGlbrdFmA8LWvGfa2Ti4XeBAt1wJqY4ndBu
	AcI7/5By/VBVo+gdTfsdTuj4xNSrvsxxpFl46Rhp3cq1WplYMgzRBDoSxCf2R98ialSs
	LqiuCUgloZ2e1u7PX9Mhbh4UDJro0j5aZiKHQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
	:references:mime-version:content-type:content-transfer-encoding;
	bh=6v3weMN7Iq+JEhdadCvrfATbozPH7v9OGoTcLNLvatw=;
	b=H2vfMV1105KhPthMwv3wnjovc1k05hFLV3QtEvWmgWraql1BYHPr2JVJJruiO6BB3K
	aQOJD9chk849P3WluSlbIQw3NP3H89a8BMNuuiEiPP1X+FhXS3FwlFjHSbphURSkPO8P
	La0ZpABlq8E2ukae6AwljEAANS8+AZkZ4YnXKp5NGb372g6Sm3XtYM43TlEMhHYpa8bu
	I5XwVhQiiaZk1SlVYCFnHphmN57fy+IHwqHe8SSqY73yyrk3uqIW/jhpPgTVLDFZxorr
	alk+hi5jiLUwYA42zfqG8cZc6mWRMHM7SA6U+Ayduk+wu+jgffKkczOlKvMWWmbs/2td
	nzZg==
X-Gm-Message-State: ALoCoQlT52SZLLsJ6XGo4GZtV+By1emK9Z+hZIJSTfMCSSS5Tux1zHZS5XtyCnm6EveYAlNWjQDB
X-Received: by 10.112.140.168 with SMTP id rh8mr20351695lbb.25.1424071517037; 
	Sun, 15 Feb 2015 23:25:17 -0800 (PST)
Received: from rsbsd.rsb ([31.200.16.157])
	by mx.google.com with ESMTPSA id s4sm221413lal.48.2015.02.15.23.25.15
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 15 Feb 2015 23:25:16 -0800 (PST)
Date: Mon, 16 Feb 2015 09:25:13 +0200
From: Beeblebrox <zaphod@berentweb.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: Live-ISO's over PXE+HTTP using loopback
Message-ID: <20150216092513.3e39a4c5@rsbsd.rsb>
In-Reply-To: <20150216062933.2e36fe63@opensuse.site>
References: <20150215213713.5123e30a@rsbsd.rsb>
	<20150216062933.2e36fe63@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22b
Cc: grub-devel <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 16 Feb 2015 07:25:24 -0000

Hi Andrei, thanks for the answer.

> You need to tell your kernel/initrd where to find ISO and it should be
> able to fetch data from it via HTTP.

I was advised on debian-live, "if ISO contains httpfs, you can boot by poin=
ting the live initramfs to the iso location on your web server"; essentiall=
y the same thing you stated.

That's done by params in the "linux" line then? Something like this?
  loopback loop0 ($root)$path$isofile
  linux (loop0)/casper/vmlinuz.efi boot=3Dcasper fromiso=3D$isofile httpfs=
=3D$loop0
  initrd (loop0)/casper/initrd.lz  }

This is not working though, so:
* Should "fromiso=3D" be full path "($root)$path$isofile"?
* For "httpfs=3D", can loop0 be used or should I revert to "($root)$path$is=
ofile"?
* Any other suggestions in above syntax appreciated.

Thanks and Regards.

--=20
FreeBSD_amd64_11-Current_RadeonKMS

