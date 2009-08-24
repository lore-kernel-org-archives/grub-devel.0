Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mfd7p-0004aU-0R
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 13:14:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mfd7n-0004Z7-71
	for grub-devel@gnu.org; Mon, 24 Aug 2009 13:14:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mfd7h-0004Wa-QP
	for grub-devel@gnu.org; Mon, 24 Aug 2009 13:14:29 -0400
Received: from [199.232.76.173] (port=52870 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mfd7h-0004WU-FL
	for grub-devel@gnu.org; Mon, 24 Aug 2009 13:14:25 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:48176)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mfd7h-0008RO-16
	for grub-devel@gnu.org; Mon, 24 Aug 2009 13:14:25 -0400
Received: by fxm26 with SMTP id 26so2100959fxm.42
	for <grub-devel@gnu.org>; Mon, 24 Aug 2009 10:14:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=pkhnxACi6IIfkDaySJg2IgXpfJLnlotUaetqdpxug1E=;
	b=c2nRwgv7jYuF2SV9HOAjVmgnbwzNEd6Ss7st+725cMWIxLSjjmamIE6CFO6aZOEfxI
	hIdfv1fqcbBrKG5yeFx36gIUZfyeJ0QK8+NEg7meDWXmSF8uoHBIZdJ8SWFGjFmHHfra
	07P+MqmRmrSDlIcJJUTnnftnNcer2q7RMH4eQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=JwfeNs6Ei4465pMYtiJMQd3wm8B/sHFFE6lrVp0lCXjC7LZvV5AYgicYcOAgUfjckd
	3quc6mhcsOf+eBqUl3aG3GhmRxw/SwsX8RZHW2nafvpJKkRy5MEl4z7l1xMEy80/uBcn
	LY6nbH0uLpDQD/ejzEFiAnmt8Rr1Grpp2xIA0=
MIME-Version: 1.0
Received: by 10.204.7.195 with SMTP id e3mr1539904bke.118.1251134062916; Mon, 
	24 Aug 2009 10:14:22 -0700 (PDT)
In-Reply-To: <20090824163817.GI11691@riva.ucam.org>
References: <20090810110102.GP11691@riva.ucam.org>
	<20090810114940.GI9344@thorin> <20090810115835.GU11691@riva.ucam.org>
	<20090810151541.GB11134@thorin> <20090810154933.GA11691@riva.ucam.org>
	<d7ead6de0908100927x3482ca60q8760ad005b248e04@mail.gmail.com>
	<20090810164117.GC11691@riva.ucam.org>
	<d7ead6de0908240726l7bf6b336re6297ea5071b0e76@mail.gmail.com>
	<20090824163817.GI11691@riva.ucam.org>
Date: Mon, 24 Aug 2009 19:14:22 +0200
Message-ID: <d7ead6de0908241014h36d06cf4v4650e82b1ccb7e5b@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Improve handling of "keep" in gfxpayload
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 24 Aug 2009 17:14:31 -0000

On Mon, Aug 24, 2009 at 6:38 PM, Colin Watson<cjwatson@ubuntu.com> wrote:
> On Mon, Aug 24, 2009 at 04:26:09PM +0200, Vladimir 'phcoder' Serbinenko wrote:
>> On Mon, Aug 10, 2009 at 6:41 PM, Colin Watson<cjwatson@ubuntu.com> wrote:
>> > On Mon, Aug 10, 2009 at 06:27:04PM +0200, Vladimir 'phcoder' Serbinenko wrote:
>> >> Framebuffer console works just fine with no KMS if video mode is
>> >> already set and video parameters passed. At least technically.
>> >
>> > Feel free to show me what I'm doing wrong, but it demonstrably does not
>> > work right now and right here, and Matthew Garrett (whose opinion I
>> > value very highly when it comes to kernelspace) says that the code
>> > necessary to make this work does not exist in Linux right now.
>>
>> AFAIK efifb does exactly that. Try adding efifb keyword to linux command line.
>
> Right, that's fine once the kernel has woken up to some extent, but it
> doesn't load in early boot when it can be important to be able to see
I haven't done tests but efifb uses the data supplied by grub and
doesn't try to modeswitch (the corresponding EFI functions are
unavailable once kernel is loaded) so it should work on any firmware
even if name suggests otherwise.
Additionally after kernel is loaded EFI test functions can'tbe used so
efifb is the only way to show diagnostic messages on EFI so I expect
it to be inited early
-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


