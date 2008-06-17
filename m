Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8ddT-0007B1-6n
	for mharc-grub-devel@gnu.org; Tue, 17 Jun 2008 12:02:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8ddQ-0007AP-3F
	for grub-devel@gnu.org; Tue, 17 Jun 2008 12:02:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8ddO-00079Y-7U
	for grub-devel@gnu.org; Tue, 17 Jun 2008 12:02:15 -0400
Received: from [199.232.76.173] (port=48723 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8ddN-00079G-TA
	for grub-devel@gnu.org; Tue, 17 Jun 2008 12:02:13 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:65069)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K8ddN-0003Nv-9c
	for grub-devel@gnu.org; Tue, 17 Jun 2008 12:02:13 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1862457tia.10
	for <grub-devel@gnu.org>; Tue, 17 Jun 2008 09:02:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=jSaj8tKItfhhGVmqsUV2+/ySI6SGnpJNflnowdcGE+0=;
	b=a8xV6J1FOcwx+BgSk3ojs1ARXaImbbJMfu5iR5npw2AXPvsDiOYcpXxgEH9uDLKOuT
	mRZTWwIW5PjiulCX6cIABVKN1Uhp5xAtFQgznZHi+UdIJ9xRuvXNH0MKnExPp/SO71om
	niwEGYWrJd5eTpL6IaCVgdy+n2Cfd+s+Wh2Lc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=fDRC/eh1TS8I/YNmLBt7O2CdBjELNLTdjVfPZsq2fvSImTusY4c33xVwyo8RwXSYSN
	KC/ZSF3KRS5cTtxmk1h4pkpJwURAEh7dS48V1j9jZrb5qzrMQXc0AFAAp/fC7kFIDb3M
	HZtmx4U+HUO76vXFVGFFCVyNiJnBB7vHEAqEo=
Received: by 10.110.90.9 with SMTP id n9mr5521783tib.53.1213718531386;
	Tue, 17 Jun 2008 09:02:11 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 17 Jun 2008 09:02:11 -0700 (PDT)
Message-ID: <ca0f59980806170902m212eedebv281ce25550990745@mail.gmail.com>
Date: Wed, 18 Jun 2008 00:02:11 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1213718105.11567.26.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806020841u348a74b7h2455c8af4cc29e75@mail.gmail.com>
	<ca0f59980806140931wbfa825fw39c1e396d0ca5e8d@mail.gmail.com>
	<1213594807.5323.8.camel@dv>
	<ca0f59980806160725w641afa7cpecd1f428ef1840dc@mail.gmail.com>
	<20080616103345.z8afx71pssscs4oo-cebfxv@webmail.spamcop.net>
	<ca0f59980806170721t61ce9ceep3c262efe2d693250@mail.gmail.com>
	<20080617151708.GA7284@thorin> <1213716735.11567.6.camel@dv>
	<ca0f59980806170847r7785ea44qb98945a595a63de@mail.gmail.com>
	<1213718105.11567.26.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Move ELF program header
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
X-List-Received-Date: Tue, 17 Jun 2008 16:02:16 -0000

On Tue, Jun 17, 2008 at 11:55 PM, Pavel Roskin <proski@gnu.org> wrote:
> On Tue, 2008-06-17 at 23:47 +0800, Bean wrote:
>> On Tue, Jun 17, 2008 at 11:32 PM, Pavel Roskin <proski@gnu.org> wrote:
>> > The real OpenFirmware fails to recognize modules embedded into the image
>> > by grub-mkimage.  I remember I spent some time fixing it, but it's
>> > broken again.
>>
>> Hi,
>>
>> Are you using the native compiler, or cross compile from i386 ? It
>> could have some effect.
>
> I'm compiling natively on PowerPC.

It could be an endian problem. Check the elf header, see if the fields are ok.

-- 
Bean


