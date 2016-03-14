Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1afUF5-0002B3-Oc
	for mharc-grub-devel@gnu.org; Mon, 14 Mar 2016 11:17:11 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40508)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matt@console-pimps.org>) id 1afUF3-000295-LV
	for grub-devel@gnu.org; Mon, 14 Mar 2016 11:17:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matt@console-pimps.org>) id 1afUEz-0003k1-J3
	for grub-devel@gnu.org; Mon, 14 Mar 2016 11:17:09 -0400
Received: from mail-wm0-x230.google.com ([2a00:1450:400c:c09::230]:34452)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matt@console-pimps.org>) id 1afUEz-0003jS-26
	for grub-devel@gnu.org; Mon, 14 Mar 2016 11:17:05 -0400
Received: by mail-wm0-x230.google.com with SMTP id p65so106420747wmp.1
	for <grub-devel@gnu.org>; Mon, 14 Mar 2016 08:17:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeblueprint-co-uk.20150623.gappssmtp.com; s=20150623;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=wQN3Sb2wL0F2Utm5sT2E6G3q1jV0dc1kXS0retd+5GY=;
	b=rm48tz/1A9rjiw+y+qiEgANOcU22NEOSUhw6VTG1FWuImP27dznI39IMS6qgttZ2/E
	vwJ2x54DLFn2gGXlj1I4qdzAHtq31ruYSwUqKCk3uNYH//6qarzhAkZyObRI1gqWTYnf
	eL/WmFouYIJd4KXVo73SLSNG0Pg2M/FZpfDoTuVjvH29CYTE8uqcb9PNYW3Pv3dVIJMh
	Vv3KvskA2Xmp180yx1dB6I9jVpVrJf7q1dSoJIGMPTzhCHzwINY6MRSiYCsQbf+G26mb
	RNltYs+6k8Xm6HeJh5NonQh7mR53EAHO3dh4Ybd9jirNV4tPG/rnD5SOENRqEwnBXZLQ
	Ij7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=wQN3Sb2wL0F2Utm5sT2E6G3q1jV0dc1kXS0retd+5GY=;
	b=YVW6LHQsLoaxtl8KYyk4N3Cgee421eCFyDZ5GZgXhtmHgw3oAmUn/3XeK7HtC3UjoB
	c7WLyJnVFV9eeX8JDuO0UJi7ttRkyLloRIkTNzCWi7QZ9Lh0SsZEYHWNBq9FUN6WOPCy
	JuIVeaBtToMbQ/n6ebLh8BvKac871+Z7qCKNwNSXLSjDbWwGX6qMjNK3FCOx5BT9uzKQ
	46HRYgTUWQB0NtE9MPDq5SkLt16jBMbF3L5UEZGV06QvQi1XnRpQrmxZf7QUgZhdGsZ5
	eLr2r0FaPbuVpsOQ3lRZga1G7gavEnaQpWcOxX08KCPB9vDOAn71JJv4Z7FX6D8LGKnU
	5lhQ==
X-Gm-Message-State: AD7BkJKsdbWJAWxI2x7/DGeEVft8X2vZDOnW0L5tLfsv1N60RXTqA+oyUbh+doBVHmTQZQ==
X-Received: by 10.28.46.82 with SMTP id u79mr19326654wmu.67.1457968623136;
	Mon, 14 Mar 2016 08:17:03 -0700 (PDT)
Received: from localhost (bcdc58e5.skybroadband.com. [188.220.88.229])
	by smtp.gmail.com with ESMTPSA id
	e4sm16642248wma.10.2016.03.14.08.17.02
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 14 Mar 2016 08:17:02 -0700 (PDT)
Date: Mon, 14 Mar 2016 15:17:01 +0000
From: Matt Fleming <matt@codeblueprint.co.uk>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: Bugs and tasks for 2.02[~rc1]
Message-ID: <20160314151701.GF2619@codeblueprint.co.uk>
References: <20160304200641.GC27106@redhat.com> <56DA9AE8.3010006@gmail.com>
	<20160307190016.GA13163@redhat.com>
	<CAEaD8JOWrxf3pytScdZdzcrF1sLR4Fu1VVKgJd5ct3zDg3V4fw@mail.gmail.com>
	<56DDE5B0.6080002@gmail.com>
	<CAEaD8JPuZq1Qqh43ZxOQa-gsY3fQkd_vpU4N_cDCU4BEBLPbHg@mail.gmail.com>
	<56DDEB3D.4010505@gmail.com> <20160307211958.GF13163@redhat.com>
	<20160307214259.GE27675@codeblueprint.co.uk>
	<CAEaD8JMvDEgq_fOCWPXZVNcyemgt=XUHsH3LGupLykdKk2QN+A@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JMvDEgq_fOCWPXZVNcyemgt=XUHsH3LGupLykdKk2QN+A@mail.gmail.com>
User-Agent: Mutt/1.5.24+41 (02bc14ed1569) (2015-08-30)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::230
Cc: Andrei Borzenkov <arvidjaar@gmail.com>,
	The development of GRUB 2 <grub-devel@gnu.org>,
	Colin Watson <cjwatson@debian.org>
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
X-List-Received-Date: Mon, 14 Mar 2016 15:17:10 -0000

On Fri, 11 Mar, at 04:51:52PM, Vladimir 'phcoder' Serbinenko wrote:
> 
> I'm ok with switching to EFI entry point for EFI platforms if plain 32-bit
> entry point stays available for platforms like coreboot. Can we agree on
> this?

Yes, the legacy 32-bit entry points won't be going anywhere. They will
still be available.

