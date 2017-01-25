Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cWJTF-00088l-OK
	for mharc-grub-devel@gnu.org; Wed, 25 Jan 2017 04:02:25 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39807)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthew.garrett@coreos.com>) id 1cWJTD-00088W-Mx
	for grub-devel@gnu.org; Wed, 25 Jan 2017 04:02:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matthew.garrett@coreos.com>) id 1cWJTC-00069o-Ua
	for grub-devel@gnu.org; Wed, 25 Jan 2017 04:02:23 -0500
Received: from mail-ua0-x229.google.com ([2607:f8b0:400c:c08::229]:34742)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <matthew.garrett@coreos.com>)
	id 1cWJTC-00069j-Qs
	for grub-devel@gnu.org; Wed, 25 Jan 2017 04:02:22 -0500
Received: by mail-ua0-x229.google.com with SMTP id 35so154273752uak.1
	for <grub-devel@gnu.org>; Wed, 25 Jan 2017 01:02:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=coreos.com; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=CTzaytWESyY+OtsWlhj/KXfjNqJlUuNiGx+umlm+Aqc=;
	b=gu5kfsKtWW5HtbUwCp03m/Y119WSwfferIqGriXwkAB3wJ3qKpfS3Lb67iMPXhe31S
	ENBx0PR3HcwQvK0A4bmgLZPcd16Ahh9A7OvYH7PFPep16xChmQ6UUSQpEFG3pYesalHn
	UPg/u5fApIC2RZhvrTeVyixBpe/LePHN4y8CY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=CTzaytWESyY+OtsWlhj/KXfjNqJlUuNiGx+umlm+Aqc=;
	b=ixqSLeru5geGUv1K63FbUu/MFg+0p1LcItTzVoxgt+GOv+q0K+8ovDuK4kFEsnpxWB
	WWKxS4w0VvlAaADgLxi/FHfi/aGJWW3QqyRIIl9DgpRvxwTrgiTFsKwdtJ1nS5SLVZhE
	DUdd+3Q9P4ftwfkZXK4ZEgYAa7l+vDR4SSdH3jNAefJWdZymclqASFJzt8yT0B2dDjdU
	I6xHPFFCS8w2MNGyJ+RwziLvRs1JR2uIxgOPsJxI4WhgjktRyrVcjne462UqREfuL+cm
	ntEs6H7y+w0EAbq56/VEBEY1ccWJZafvcPcPsalSRDM7iXIRakYfDmdJPNFjx4gEFoQJ
	Bv2A==
X-Gm-Message-State: AIkVDXIKyz+cBhZVGzn4gNoBqbfUtFYSMa1UKuNjWMuV351CLB24eNYWvf9m4YmuNORfi4tuRNlgZfISmS5j54oO
X-Received: by 10.176.5.134 with SMTP id e6mr20591587uae.108.1485334942000;
	Wed, 25 Jan 2017 01:02:22 -0800 (PST)
MIME-Version: 1.0
Received: by 10.103.148.26 with HTTP; Wed, 25 Jan 2017 01:02:21 -0800 (PST)
In-Reply-To: <20170125083517.GD16351@linux-9gqx.suse.de>
References: <20170124003601.24612-1-mjg59@coreos.com>
	<20170124003601.24612-5-mjg59@coreos.com>
	<411c7ef8-85a2-afd8-7446-0fd8d3d98616@gmail.com>
	<CAPeXnHvEWz_3Dwmkqn+y3SBRKuQB=SdBK+4x-NmZnc1LbGagJA@mail.gmail.com>
	<20170125061847.GB16351@linux-9gqx.suse.de>
	<CAPeXnHsg4e+F_do3oZU9g56MeHLabH0qTC6Hrj2GQB8-hnm3UA@mail.gmail.com>
	<20170125083517.GD16351@linux-9gqx.suse.de>
From: Matthew Garrett <mjg59@coreos.com>
Date: Wed, 25 Jan 2017 01:02:21 -0800
Message-ID: <CAPeXnHsgHiPuDbZv0if9og_eD3VX5QgqQd9yyrWHYP23dS8H_w@mail.gmail.com>
Subject: Re: [PATCH 4/4] Allow protocol to be separated from host with a
	semicolon
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::229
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
X-List-Received-Date: Wed, 25 Jan 2017 09:02:24 -0000

On Wed, Jan 25, 2017 at 12:35 AM, Michael Chang <mchang@suse.com> wrote:
> On Tue, Jan 24, 2017 at 10:21:22PM -0800, Matthew Garrett wrote:
>> We're passing the bootfile to grub in order to obtain further
>> configuration, so the firmware isn't relevant here.
>
> I mean that firmware may not be involved for now but it may be helpful someday
> to carry that very same config booted by firmware as is.

The information is there. If local configuration doesn't choose to do
something that overrides it, it will stay there.

> And firmware did have implications to $prefix, if it's not been set, the value
> would be the booted device and path pass by firmware. To keep from ABI
> conflicts in modules loaded from elsewhere, you should not change it (in that
> further configration) unless you know the modules will always be compatible in
> new $prefix location.

The DHCP server provided the initial copy of grub, so it should ensure
that it only provides links to configuration that will provide
compatible modules. This is no worse than supporting reading config
fragments off disk that might redefine prefix.

