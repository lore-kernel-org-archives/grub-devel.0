Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bLcBc-00038Q-L7
	for mharc-grub-devel@gnu.org; Fri, 08 Jul 2016 16:15:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53380)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bLcBY-0002t0-Fz
	for grub-devel@gnu.org; Fri, 08 Jul 2016 16:15:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bLcBS-00078O-5k
	for grub-devel@gnu.org; Fri, 08 Jul 2016 16:15:39 -0400
Received: from mail-lf0-x236.google.com ([2a00:1450:4010:c07::236]:36542)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bLcBR-00077z-QB
	for grub-devel@gnu.org; Fri, 08 Jul 2016 16:15:34 -0400
Received: by mail-lf0-x236.google.com with SMTP id q132so34479284lfe.3
	for <grub-devel@gnu.org>; Fri, 08 Jul 2016 13:15:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=SjVsxxmG5dKAUDTLCYqCrB4wQYGvUvGrfxZszeVCvRk=;
	b=pszRZ0aU4NhBrW/dYh9xDy81TfWLs7h6xnvBaf4aYddFWgW7wf7D93U1AUYBGmNAIU
	VbJ03w2+kvHo1OVzwr/PK4Wlf/OLQFXk2Y7syZsx/PpZ18WcyXL4KGtwpIPgx+Ra6/RJ
	31UO155vnehpD+G+4nAv+AzNx0tjWZTOfJqMg9xPvbcTvgYWnit5iDEFg8/53Aydcqlu
	QCbSuBdi+U/auGYFFjiAX7Sd8hw7XNNK7C1WXA61rxPRnARgKebSQSmCc/HSh96/Fe8e
	xNYQlBYccbdPOw0wdZGbuvYF/Ej3olzwr4XKlvTCsTH6T2bZIVBKCEPDGTfZpQ9I55My
	4KYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=SjVsxxmG5dKAUDTLCYqCrB4wQYGvUvGrfxZszeVCvRk=;
	b=k4XkPIVRlLgr495GCBHM41Nr3HlST3gL3MrMlZR0gqsWhu2pkzY7iMToiVh9IcTZjp
	R/gJ7R5NZrnvN4YTzZB89AjC2kXSuFqTKVAd2lO7xc3Y5SkQ449apoEJ4WwsxJkN5qFl
	vg/MXv82RLl/6X2kG8rOTbzc/1jdnloZSwSGo8IskEwBqPEyAyGsZ5MOyyRMbsCWxFWT
	oHypCkk9PKv7tOkyC01JnmJFlikdLNO/da3PZBp92nAyeyFUwdzyAkAJJiV3/mPxuVbB
	V+CdMHXk7BqUDWeG13xA2hXE6Bljka4pevmsI45Sxz76FAc+OdOdupu9Jg6CTiHSfoFo
	9Srw==
X-Gm-Message-State: ALyK8tIAyjs0peTsmz86BVKg9H1oXm7g1F6U3BLcCAbfu2hLbU+r17AVmGbiqsgWeSMtyQ==
X-Received: by 10.25.213.198 with SMTP id m189mr2228630lfg.130.1468008931499; 
	Fri, 08 Jul 2016 13:15:31 -0700 (PDT)
Received: from [192.168.1.44] (ppp109-252-91-231.pppoe.spdop.ru.
	[109.252.91.231]) by smtp.gmail.com with ESMTPSA id
	o193sm859934lfo.49.2016.07.08.13.15.30
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 08 Jul 2016 13:15:30 -0700 (PDT)
Subject: Re: GRUB does not work when sb_meta_uuid is set on XFSv5
To: The development of GNU GRUB <grub-devel@gnu.org>, jack@suse.cz
References: <BY2PR19MB0165BAFD20FAC56A4A0A04C9A43A0@BY2PR19MB0165.namprd19.prod.outlook.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <578009E2.3040606@gmail.com>
Date: Fri, 8 Jul 2016 23:15:30 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.8.0
MIME-Version: 1.0
In-Reply-To: <BY2PR19MB0165BAFD20FAC56A4A0A04C9A43A0@BY2PR19MB0165.namprd19.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::236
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
X-List-Received-Date: Fri, 08 Jul 2016 20:15:41 -0000

06.07.2016 14:36, Marcos Mello пишет:
> Background:
> 
> Kernel 4.3
> http://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git/commit/?id=ce748eaa65f2e9392ba82726503c8d994ffd6393
> 
> xfsprogs 4.2.0
> http://oss.sgi.com/cgi-bin/gitweb.cgi?p=xfs/cmds/xfsprogs.git;a=commit;h=9c4e12fb60c15dc9c5e54041c9679454b42cb23e
> 
> I am using Xubuntu 16.04, which has 2.02-beta2 plus XFSv5 patches (1570140,
> a139188, d3ffeb9, b6e80c7, ff3c200, 049dcfa) backported.
> 
> grub-install verbose output before "xfs_admin -U generate <dev>":
> 

This is due to XFS_SB_FEAT_INCOMPAT_META_UUID bit set. Jan, is it enough
to add this bit to XFS_SB_FEAT_INCOMPAT_SUPPORTED or we need extra code
to support it?



