Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vno3V-0003Wu-CK
	for mharc-grub-devel@gnu.org; Tue, 03 Dec 2013 06:22:17 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52787)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fabio.fantoni@m2r.biz>) id 1Vno3M-0003Va-Mq
	for grub-devel@gnu.org; Tue, 03 Dec 2013 06:22:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fabio.fantoni@m2r.biz>) id 1Vno3F-0006YC-Ai
	for grub-devel@gnu.org; Tue, 03 Dec 2013 06:22:08 -0500
Received: from mail-bk0-f48.google.com ([209.85.214.48]:37208)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fabio.fantoni@m2r.biz>) id 1Vno3F-0006Y7-3x
	for grub-devel@gnu.org; Tue, 03 Dec 2013 06:22:01 -0500
Received: by mail-bk0-f48.google.com with SMTP id v10so5898090bkz.21
	for <grub-devel@gnu.org>; Tue, 03 Dec 2013 03:22:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:content-type
	:content-transfer-encoding;
	bh=zOljKh+rcjzkoHH5bDX418GGWH/S7jzK6HUcRzInsw8=;
	b=HAYjV1K4UqCU4X099eaQ57Y5XX8z7N/tmEpBpFKBa7K/YOeHhpZmu8MeyX4AsOmjWD
	R51FOwkdd8NZlD3q5H/6moB6SAA6hkStBQUhq1kLTUxbdb2FYLAxahVyOkzc01iBu86Z
	j1TD/QsjzXg57rUXERFpungjluCOZPCCUcn/CmjfgTTRgKpTIiTC4gSQeoZRu+Nv0jwu
	QuY+TAigISvvDFSADW/fq0fI/2Jskzzzg5QIlhRN6CFSOeYDortOAVUHd1YmwfPNvE9t
	VizLjG35FH5hKjEjfWYbpApGnnD5/NUybrEQCtyX7PGbZUVw/BoFPRjsIdfIiuuehvPr
	YsYg==
X-Gm-Message-State: ALoCoQksAGrhvb//FBNI5+qcBX5iA7KFR2urnrNL/6EfpPdw0eq8HfP1TOVr3yAAxo+kfg1mM8Mz
X-Received: by 10.204.123.3 with SMTP id n3mr711524bkr.73.1386069720114;
	Tue, 03 Dec 2013 03:22:00 -0800 (PST)
Received: from [192.168.1.26] (ip-73-126.sn2.eutelia.it. [83.211.73.126])
	by mx.google.com with ESMTPSA id qe6sm78106561bkb.5.2013.12.03.03.21.59
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 03 Dec 2013 03:21:59 -0800 (PST)
Message-ID: <529DBED9.80105@m2r.biz>
Date: Tue, 03 Dec 2013 12:22:01 +0100
From: Fabio Fantoni <fabio.fantoni@m2r.biz>
User-Agent: Mozilla/5.0 (Windows NT 6.1; WOW64;
	rv:24.0) Gecko/20100101 Thunderbird/24.1.1
MIME-Version: 1.0
To: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
Subject: Re: [Xen-devel] pvgrub2 is merged
References: <527EA084.6000706@gmail.com>	<5283DD8F.5080103@gmail.com>	<alpine.DEB.2.00.1311141213350.11266@procyon.dur.ac.uk>	<alpine.DEB.2.00.1311141657530.28334@procyon.dur.ac.uk>	<52850918.1040406@gmail.com>	<alpine.DEB.2.00.1311141835430.28334@procyon.dur.ac.uk>	<52851D28.1090905@gmail.com>	<52851D77.6060203@gmail.com>	<alpine.DEB.2.00.1311142058000.23922@procyon.dur.ac.uk>	<5285440B.2040301@gmail.com>	<5293733B.3090604@m2r.biz>	<alpine.DEB.2.00.1311251913210.16022@procyon.dur.ac.uk>	<5294E157.90708@m2r.biz>	<20131126221221.3fe316e3@opensuse.site>	<5295D867.9050306@m2r.biz>	<5295DCA0.2010805@gmail.com>	<529616EA.4000504@m2r.biz>	<529617B7.2020507@gmail.com>	<52961CD5.1040009@m2r.biz>
	<20131127213552.3120f5e5@opensuse.site>
	<52973FF8.7040502@m2r.biz> <52974D98.3090608@gmail.com>
	<5297508C.40607@m2r.biz> <52987A43.9070806@m2r.biz>
	<52987D7F.3050006@gmail.com> <52988F86.6050008@m2r.biz>
	<529DB2F1.4080509@m2r.biz> <529DB363.7080003@gmail.com>
In-Reply-To: <529DB363.7080003@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.214.48
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	xen-devel <xen-devel@lists.xensource.com>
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
X-List-Received-Date: Tue, 03 Dec 2013 11:22:16 -0000

Il 03/12/2013 11:33, Vladimir 'φ-coder/phcoder' Serbinenko ha scritto:
> On 03.12.2013 11:31, Fabio Fantoni wrote:
>> If you need more tests/informations tell me and I'll post them.
> I've already asked you for exact kernel that I can download (and SHA512
> to check it's the same one) and got only vague response
>

Thanks for reply.
The actual kernel used is from this package:
http://packages.debian.org/sid/linux-image-3.11-2-amd64

I already checked kernel's files integrity with md5 (using the debian 
package's md5sums file and is correct).
Same domU with pygrub with manual and minimal grub.cfg configuration and 
it boots correctly, but with pvgrub2 and grub.cfg created automatically 
(see attachment of previous mail) it doesn't boot.

Thanks for any reply.

