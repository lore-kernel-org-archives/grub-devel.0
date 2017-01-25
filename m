Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cWJRU-0006qY-RQ
	for mharc-grub-devel@gnu.org; Wed, 25 Jan 2017 04:00:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39400)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthew.garrett@coreos.com>) id 1cWJRS-0006qR-U7
	for grub-devel@gnu.org; Wed, 25 Jan 2017 04:00:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matthew.garrett@coreos.com>) id 1cWJRS-0005kT-0w
	for grub-devel@gnu.org; Wed, 25 Jan 2017 04:00:34 -0500
Received: from mail-ua0-x22d.google.com ([2607:f8b0:400c:c08::22d]:35638)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <matthew.garrett@coreos.com>)
	id 1cWJRR-0005kM-S3
	for grub-devel@gnu.org; Wed, 25 Jan 2017 04:00:33 -0500
Received: by mail-ua0-x22d.google.com with SMTP id y9so155235058uae.2
	for <grub-devel@gnu.org>; Wed, 25 Jan 2017 01:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=coreos.com; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=qIklTbJXo+qAzw5BAom3DY1Tn9u0Eem2l/x2mPyA6vo=;
	b=h0DtZbm7hTztafqAEj/O5sLEixZ0xpecGQnRaeKzEZhdXLG1qpoABVG75ZTZzzFtk6
	qT7yB9VWnckXTulMgmQvU6M7kOCF60hMqfiNdDRymQoPxfoamF0BL5/8ujbjIyjynP0s
	BCTyE9nRZPqsBxSM+WlSI8kN23EPN172CkyOM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=qIklTbJXo+qAzw5BAom3DY1Tn9u0Eem2l/x2mPyA6vo=;
	b=gFvfAIFVIMMN5ecGylXxp6tkS4gG3V8CrrfsizgEE2IB9K2cyAw/NfEYdMAzYD3n87
	MGRBFlwQrvyf+6vNr6SmBormNhyyPVg2ALwcExHAIOvWFLpro/6pNNvNQ40zMmA3nPON
	9ofiRXcMJ56y4WdmCJjT/6aDvoDYpArSWh7WLPu6bQxCR7R+kI1igNGr5g0I6PPFMlmK
	pC/HjPClFsWCkpYztHhNjOu6vvuGcs2KMj465vUcqJPsS3HfTRp9mjtxp/gOvpY09TWF
	HqudypqlZDXzV1vnPHVe7/7Xyoz1e511e14M7LVAanqSaix6DleNgqLwzSRU9lzZK2SB
	vFhA==
X-Gm-Message-State: AIkVDXLshjaGpJMwQGX3PZ6AXdQjSI55WbUqwxQ0ckyoBh6806ATy9m1G3T3mn7BgAEnUSrQ0iYqg/8aojHvtWqt
X-Received: by 10.176.65.101 with SMTP id j92mr21601987uad.57.1485334832966;
	Wed, 25 Jan 2017 01:00:32 -0800 (PST)
MIME-Version: 1.0
Received: by 10.103.148.26 with HTTP; Wed, 25 Jan 2017 01:00:32 -0800 (PST)
In-Reply-To: <CAA91j0XHgMG++HVA7D907HrVrgtY6ZcjjUERo56_+Rev+PW44g@mail.gmail.com>
References: <20170124003601.24612-1-mjg59@coreos.com>
	<20170124003601.24612-5-mjg59@coreos.com>
	<411c7ef8-85a2-afd8-7446-0fd8d3d98616@gmail.com>
	<CAPeXnHvEWz_3Dwmkqn+y3SBRKuQB=SdBK+4x-NmZnc1LbGagJA@mail.gmail.com>
	<f3b6b1cf-5266-de41-6956-156671776404@gmail.com>
	<CAPeXnHsLX8G+YmFm_XrgxiZKjkZ0RR8TKZ2bMqunft4RerofCw@mail.gmail.com>
	<a0381e34-c561-e5a7-459e-68cc49f0435a@gmail.com>
	<CAPeXnHuMxXqHDs3W_HoFvsJVNBMYjGqp+UgGL7j5SRwSBnzx6w@mail.gmail.com>
	<CAA91j0WLKLSFnGzOnuEvV5N9ec3LLxv0bUYTdkbZjSac+nmVsw@mail.gmail.com>
	<CAPeXnHvdiFSV39LhHbLKsZghm-2rVMu-as7fmeuZKJbXq4JiyA@mail.gmail.com>
	<CAA91j0XHgMG++HVA7D907HrVrgtY6ZcjjUERo56_+Rev+PW44g@mail.gmail.com>
From: Matthew Garrett <mjg59@coreos.com>
Date: Wed, 25 Jan 2017 01:00:32 -0800
Message-ID: <CAPeXnHuyKWT-zfCJ-XUPxTjBgKu9wHE-M+hj0-37z7q4ok_4Hw@mail.gmail.com>
Subject: Re: [PATCH 4/4] Allow protocol to be separated from host with a
	semicolon
To: Andrei Borzenkov <arvidjaar@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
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
X-List-Received-Date: Wed, 25 Jan 2017 09:00:35 -0000

On Tue, Jan 24, 2017 at 11:37 PM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> On Wed, Jan 25, 2017 at 10:16 AM, Matthew Garrett <mjg59@coreos.com> wrote:
>> My experience is that configfile (http,example.com)grub/config works
>> as you'd expect it to, and that set
>> endpoint=$net_efinet0_dhcp_boot_file; configfile $endpoint does the
>> same. Am I hitting some corner case where things are being incorrectly
>> parsed and so giving me unintended functionality?
>>
>
> When grub starts it tries to determine device and path it was booted
> from. For network boot it currently means examining DHCP ACK packet
> that is normally provided by firmware and setting device to
> tftp,$next_ip and path to $bootfile. There is no provision to set
> protocol to anything else nor to parse $bootfile to extract
> protocol/server.
>
> If you speak about "configfile something" you are past this point so
> DHCP $bootfile option is not relevant at all.

The variable is accessible to any configuration file that was built
into the grub binary, so it's still very relevant. Our flow is to have
the firmware DHCP and obtain grub, then have grub send a new DHCP
request with a different user agent (see previous patch) and obtain a
new bootfile.

>> How are custom DHCP options handled? I can't find anything in the
>> documentation about them being interpreted, and a quick look at the
>> code only shows it setting known variables.
>
> You have net_get_dhcp_option to fetch arbitrary option value from DHCP
> ACK packet and put it in variable for further processing. I'm
> definitely open to improving this command to make it more useful if it
> turns out lacking something.

Hm. In theory sticking everything in option 43 and parsing it out in
the config is possible - in practice the only reason that would be
necessary right now is that grub uses the same separator as dnsmasq,
and a trivial patch to grub would make it much easier to provide
configuration on the dnsmasq command line.

