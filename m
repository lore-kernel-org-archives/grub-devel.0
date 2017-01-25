Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cWX4D-00027a-NK
	for mharc-grub-devel@gnu.org; Wed, 25 Jan 2017 18:33:29 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53927)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthew.garrett@coreos.com>) id 1cWX4B-00027T-UE
	for grub-devel@gnu.org; Wed, 25 Jan 2017 18:33:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matthew.garrett@coreos.com>) id 1cWX4B-0006mc-0A
	for grub-devel@gnu.org; Wed, 25 Jan 2017 18:33:28 -0500
Received: from mail-ua0-x22d.google.com ([2607:f8b0:400c:c08::22d]:33411)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <matthew.garrett@coreos.com>)
	id 1cWX4A-0006mY-Qy
	for grub-devel@gnu.org; Wed, 25 Jan 2017 18:33:26 -0500
Received: by mail-ua0-x22d.google.com with SMTP id i68so170788209uad.0
	for <grub-devel@gnu.org>; Wed, 25 Jan 2017 15:33:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=coreos.com; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-transfer-encoding;
	bh=POouJ5gKo+QNUWo1bqSVp2SKMGMNCdjqm+ugVflFyvU=;
	b=FX9vH2nGOYT98PrUkdFV6ZDC81PeI20rSBMToPqqW3+9uAPcC6L1pugRgSHJmH9LrQ
	D8EvIjgnse8+vulXAwsDciTl5c9bW/wdr7R1wsa9WBNZ1O2A931/+LdDWkWUHbV5Rp4U
	tGXLGEM48xiYw3I2KSe0BGBBIbBtcl9OqLEPs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-transfer-encoding;
	bh=POouJ5gKo+QNUWo1bqSVp2SKMGMNCdjqm+ugVflFyvU=;
	b=oHbz4Cd2gMbCyQWLn7+A68iYzVVruTFcsb0fUtfc0HZMcyFDUS5Gt14ux4RIXm4xsx
	ia492/9AYPM7OTRdh7SSdXrukML0wEImHqPYd/4Oz2OA08ui5n3R8aswskkGlFfVDwQZ
	nQWIDTzIhpYyJfBcCSGSaziYHZvejF3HbNcqY01d2ECrtjVcFXMbWaa4xG6ZNt/phS/+
	TCMKi9BctNchaWoOYpKQJzfF5aWJ+t+B8rUxFpscU9rwmHMZrPnDr8UjuulM754S/2Zl
	g2L7OitxXTziXHLoIvgMBLmo64ZGjagsr+Q8VLgOE43dFO7Iirj2iaE1L6dDAW+3aePC
	tMfQ==
X-Gm-Message-State: AIkVDXLMf7f9P6Ia7yRJsD0jqtYdGD4vEEk3S7z7v2Adw4zuOiC1Vk7sseA5OeiQrqKkRGggwqsoY46YN6YEAjZR
X-Received: by 10.176.91.72 with SMTP id v8mr22515492uae.23.1485387206144;
	Wed, 25 Jan 2017 15:33:26 -0800 (PST)
MIME-Version: 1.0
Received: by 10.103.148.26 with HTTP; Wed, 25 Jan 2017 15:33:25 -0800 (PST)
In-Reply-To: <12615df1-0935-3e04-1520-42f780f42155@gmail.com>
References: <20170124003601.24612-1-mjg59@coreos.com>
	<20170124003601.24612-5-mjg59@coreos.com>
	<411c7ef8-85a2-afd8-7446-0fd8d3d98616@gmail.com>
	<CAPeXnHvEWz_3Dwmkqn+y3SBRKuQB=SdBK+4x-NmZnc1LbGagJA@mail.gmail.com>
	<12615df1-0935-3e04-1520-42f780f42155@gmail.com>
From: Matthew Garrett <mjg59@coreos.com>
Date: Wed, 25 Jan 2017 15:33:25 -0800
Message-ID: <CAPeXnHvDT1hvpfboSRu2Z_mbm33Hnj1=tB3bdp6WqbWSaqzTCQ@mail.gmail.com>
Subject: Re: [PATCH 4/4] Allow protocol to be separated from host with a
	semicolon
To: Andrei Borzenkov <arvidjaar@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::22d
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
X-List-Received-Date: Wed, 25 Jan 2017 23:33:28 -0000

On Wed, Jan 25, 2017 at 9:30 AM, Andrei Borzenkov <arvidjaar@gmail.com> wro=
te:
> 24.01.2017 23:50, Matthew Garrett =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> The DHCP server will return a string in the boot_file field. If you
>> want to indicate that this file should be obtained over http, the
>> easiest way to handle this is to provide a boot file in the form
>> (http,host)filename. Unfortunately dnsmasq uses commas to tokenise its
>> configuration parameters and there appears to be no way to override
>> that, which makes it impossible to provide a boot file in this form.
>
> Really?
>
> dnsmasq -d -z --dhcp-range=3D192.168.11.20,192.168.11.30 --dhcp-option
> option:bootfile-name,'(http,1.2.3.4)/foo/bar' -i eth1
>
>
> Bootstrap Protocol (ACK)
> ...
>     Option: (67) Bootfile name
>         Length: 23
>         Bootfile name: (http,1.2.3.4)/foo/bar
>     Option: (255) End
>         Option End: 255

Huh. Apparently I was very confused. Sorry about the waste of time!

