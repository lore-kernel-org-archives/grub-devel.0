Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W3IsO-0003SI-93
	for mharc-grub-devel@gnu.org; Wed, 15 Jan 2014 00:18:52 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49345)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W3IsM-0003P9-3E
	for grub-devel@gnu.org; Wed, 15 Jan 2014 00:18:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W3IsL-0006cf-6V
	for grub-devel@gnu.org; Wed, 15 Jan 2014 00:18:50 -0500
Received: from mail-we0-x22d.google.com ([2a00:1450:400c:c03::22d]:41096)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W3IsK-0006ca-Vr
	for grub-devel@gnu.org; Wed, 15 Jan 2014 00:18:49 -0500
Received: by mail-we0-f173.google.com with SMTP id t60so1286013wes.4
	for <grub-devel@gnu.org>; Tue, 14 Jan 2014 21:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=hLbboXW8CQztZKEzNH+1pQG0DHYbq1ROJ/eGLkiWAa8=;
	b=rew2PqE3kNOcLQvMqWaD0S1rISCRfzlRn+byXbiPkFkzzJThdtElHLhlm0WB0UW1ek
	JafmJORv76fSducTHvaBHQl5m9vrMRO+v/YPkTyEues0mx8vQAgAvxsSTvXzyngrYWnv
	NTyDGEDds1nkt7DXONYZCUg6HbhM2vRtmOZH6AsvGtUj7xgcr0eXfmmJc+vFSdEInNr2
	hN2vBNnkSB55fG+5oiAYcdko5jQ4BeJHb4MHkY8bNP31Q/1/o60Edo9bYgjMQk4t01RT
	K8ALzZiRpcgVsZXmOU7dXHPb+Nd2Fu5niDmXGYL+3HWn5YTiU5BU131kLsa+3ZyU5VIs
	RuQA==
MIME-Version: 1.0
X-Received: by 10.194.219.232 with SMTP id pr8mr216819wjc.6.1389763127636;
	Tue, 14 Jan 2014 21:18:47 -0800 (PST)
Received: by 10.216.237.133 with HTTP; Tue, 14 Jan 2014 21:18:47 -0800 (PST)
In-Reply-To: <20140109165841.GA20105@beren.br.ibm.com>
References: <20131223113410.Horde.LfYohJir309SuGYCUmW1mHA@imap.linux.ibm.com>
	<1387818177.918.31.camel@opensuse.site>
	<20131226172524.GA8868@beren.lan>
	<20140108185727.GA15022@beren.br.ibm.com>
	<20140109070516.668ad4ba@opensuse.site>
	<20140109165841.GA20105@beren.br.ibm.com>
Date: Wed, 15 Jan 2014 09:18:47 +0400
Message-ID: <CAA91j0X=bm_nbBsXTnHj4XABs4ZVcOFdHgpG8AZ1XdAM+RDhXA@mail.gmail.com>
Subject: Re: Request a freeze exception for vlantag feature
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::22d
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
X-List-Received-Date: Wed, 15 Jan 2014 05:18:51 -0000

On Thu, Jan 9, 2014 at 8:58 PM, Paulo Flabiano Smorigo
<pfsmorigo@linux.vnet.ibm.com> wrote:
>
> Virtual lan priority is an option in PowerPC SMS:
>

Packet priorities are entirely optional. I'd love to see real life
case when network does *not* work without setting CoS field. I have
not heard or seen any.

>
> Maybe we can use the priority and DEI of incoming package as the values for the
> following packages. What do you think?
>

That complicates code and will likely remain untested corner case.

>> May be it should really start using proper options at this point
>> keeping existing three argument form as legacy.
>>
>> net_add_addr --if=... --addr=... --mask=... --vlan=... --hw=... card
>
> I prefer the current format but we can switch to another if it's more suitable.
>

I'm fine with leaving current arguments as is, but new ones should go
in as proper options. It makes no sense to reimplement argument
parsing that we already have. Besides

> +      if (argc == vlan_pos + 4)
> +        grub_set_vlantag (&inf->vlantag, &args[vlan_pos]);

So you want to force everyone to always use "vlan 0 0 N" even though
most users will never need first two numbers (and likely even do not
know what these zeroes are there for).

If you start to add CLI support (besides special support for boot time
configuration) you also need to add printing of VLAN tag in
net_list_addr and support for DHCP over VLAN in net_bootp as well.

