Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xy3o5-0007LI-EF
	for mharc-grub-devel@gnu.org; Mon, 08 Dec 2014 14:17:17 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36073)
	by lists.gnu.org with esmtp (Exim 4.71) (envelope-from <g@maral.me>)
	id 1Xy3nz-0007L6-PF
	for grub-devel@gnu.org; Mon, 08 Dec 2014 14:17:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <g@maral.me>) id 1Xy3nv-0004pD-IZ
	for grub-devel@gnu.org; Mon, 08 Dec 2014 14:17:11 -0500
Received: from mail-pa0-x236.google.com ([2607:f8b0:400e:c03::236]:41325)
	by eggs.gnu.org with esmtp (Exim 4.71) (envelope-from <g@maral.me>)
	id 1Xy3nv-0004p5-3O
	for grub-devel@gnu.org; Mon, 08 Dec 2014 14:17:07 -0500
Received: by mail-pa0-f54.google.com with SMTP id fb1so5808699pad.27
	for <grub-devel@gnu.org>; Mon, 08 Dec 2014 11:17:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maral.me; s=gamaral;
	h=date:from:to:subject:message-id:reply-to:mime-version:content-type
	:content-disposition:user-agent;
	bh=Vim+gvD+fso1ukUeDO3V6y+l+rRBL1b8gbebUIe81Qc=;
	b=kOJL3drwoPMwg9G0Ke3yeEyXLDDtpoKtXXduuq/Wa30jEiN0yOkVHmY5MhH0cTdsq0
	TjjB1c25B63gyAc4RNT89GGo74ZYnY4Wu5EpzRwkDSZ7zH+2w8LF94TfyJHeD5GirLSc
	NafUUTYKBozbYKXmU5xvYBUBB7kUOiebahvZk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:reply-to
	:mime-version:content-type:content-disposition:user-agent;
	bh=Vim+gvD+fso1ukUeDO3V6y+l+rRBL1b8gbebUIe81Qc=;
	b=A8DMM8PsKVBymEcFqDEJCuXzrYzxzVdqVrIX6CXCS4K4BUscsMecocvUecz/aXNpW/
	dfC3OaQM9kMfp2veEqWGz5Ix7zvsAlPqRLP1oVMy62EVveOLlEbFZGZ8X6AUCjcinF82
	izHOscYtYh9YMEDRMuE+iwa1tVoLFepKWBHs6bMSnIoc0Os58cLO5E/Q8kBvk7a9Y2BR
	GF1vlLZAlqcbjYFCW8z39pR7zf9TWhDhJAB9D0TYg+kJ3tOEtPmZB5vgFQ2kmXyAM+B+
	Ryt8eucXo5Okh4dSiFAhFTsDl3BrkYCx9QgcBBl1E8Ogs6+54HpkjjQpi5esIuXQxT0K
	kkpg==
X-Gm-Message-State: ALoCoQnCwzP56CWZiykBaD2P0C5lBiBQ/N+VMkYGJlKLkI4lSdIHn63xKo3Jk6rWqG9lTHeHgTIf
X-Received: by 10.68.246.164 with SMTP id xx4mr64081270pbc.64.1418066225704;
	Mon, 08 Dec 2014 11:17:05 -0800 (PST)
Received: from localhost (201.171.5.63.dsl.dyn.telnor.net. [201.171.5.63])
	by mx.google.com with ESMTPSA id
	wo3sm36931406pbc.79.2014.12.08.11.17.03 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 08 Dec 2014 11:17:04 -0800 (PST)
Date: Mon, 8 Dec 2014 11:17:01 -0800
From: Guillermo Amaral <g@maral.me>
To: grub-devel@gnu.org
Subject: Implementing ATA unlock in Grub hdparm
Message-ID: <20141208191701.GA32180@enterprise.localdomain>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Operating-System: Gentoo Linux/3.16.5-gentoo-enterprise (x86_64)
X-Crypto: GnuPG/2.0.11 http://www.gnupg.org
X-GPG-Key: http://dl.guillermoamaral.com/public.asc
X-GPG-Fingerprint: E068 811D 4AA2 7FDA A327 38BD 640D 014C 76FE 7D5A
User-Agent: Mutt/1.5.22 (2013-10-16)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400e:c03::236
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
X-List-Received-Date: Mon, 08 Dec 2014 19:17:16 -0000

Hi guys,

I've got some free time on my hands and I was thinking of adding ATA
unlock support in grub's hdparm implementation.

I wanted to see if somebody was actively working on this, or if somebody
would be opposed to it being implemented.

My main reason for wanting this feature is to give unlock support to
systems that don't support it through the BIOS. My laptop for example
(an HP DV7-somethingorother) has no such support, so I'm forced to use a
custom initrd to unlock and freeze my drives.

Cheers,
G

-- 
gamaral
http://guillermoamaral.com/
http://about.me/gamaral


