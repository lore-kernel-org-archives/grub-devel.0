Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KkMLH-0006dn-F1
	for mharc-grub-devel@gnu.org; Mon, 29 Sep 2008 13:15:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KkMLG-0006ch-A3
	for grub-devel@gnu.org; Mon, 29 Sep 2008 13:15:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KkMLE-0006ap-Mz
	for grub-devel@gnu.org; Mon, 29 Sep 2008 13:15:25 -0400
Received: from [199.232.76.173] (port=55057 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KkMLE-0006aj-K0
	for grub-devel@gnu.org; Mon, 29 Sep 2008 13:15:24 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:27759)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KkMLE-0004SP-2h
	for grub-devel@gnu.org; Mon, 29 Sep 2008 13:15:24 -0400
Received: by ti-out-0910.google.com with SMTP id u5so2599321tia.10
	for <grub-devel@gnu.org>; Mon, 29 Sep 2008 10:15:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=Ca+rl6LNYdFv1KvcD2mnCTyfoEIhOKM/IHA4PtvZjgE=;
	b=PDUiQSrTsaJNN4kto/si2b3g/xAuWfqG8dJiOAs/gDB37ah6uhLkNBkFIFXPGf8KlY
	O2a41XNLikhm5STQPiGRN04JrTivWtR2Sa2Y43dHylOP47dOraXR05CwRYJQySiFhKYz
	/aurLs2/BbpuTXn6uW+YLiVuzmeohAqS/NlBE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=klpMNkoogYWlM9kM0Vn6X4eLiKqJ/lLuMK9MjXLE3MqOAs3b/hSP9BZ2wtDUizOaR9
	z4zYSx0aFQX97UY2WWq7lEenDwjWMS4d1YvhiIv7IWEZvHd3Ns0PkxRKil/4M5FYyNsq
	J9jt5oDkMdEaSRHDTbY5qNBcZiplLZa3I2VtY=
Received: by 10.110.33.15 with SMTP id g15mr1639071tig.38.1222708521718;
	Mon, 29 Sep 2008 10:15:21 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Mon, 29 Sep 2008 10:15:21 -0700 (PDT)
Message-ID: <ca0f59980809291015t3c04dbb5g8aa91d8aeb56e0a8@mail.gmail.com>
Date: Tue, 30 Sep 2008 01:15:21 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080929150739.GC12979@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080928200814.GA20816@thorin>
	<460f92b70809290131g5f1ffb7rc1bb32589ea971a8@mail.gmail.com>
	<20080929150739.GC12979@thorin>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: strange iso9660 bug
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
X-List-Received-Date: Mon, 29 Sep 2008 17:15:26 -0000

On Mon, Sep 29, 2008 at 11:07 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Mon, Sep 29, 2008 at 11:31:29AM +0300, Urja Rannikko wrote:
>> On Sun, Sep 28, 2008 at 11:08 PM, Robert Millan <rmh@aybabtu.com> wrote:
>> >
>> > Hi,
>> >
>> > I was having a look at this iso9660 image:
>> >
>> >  http://syllable.info/Syllable-0.6.4-LiveCD-1.1.iso.bz2
>> >
>> > and GRUB seems to behave strangely with it.  When its contents are listed by
>> > Linux, GRUB Legacy or isoinfo, you get a long list (the "real" data), but
>> > when they're listed by GRUB 2, you get a short list with only 3 files:
>> >
>> >  - autorun.inf
>> >  - some *.ico file
>> >  - readme.txt
>> >
>>
>> One gets those for windows files in linux by doing:
>> mount -o loop,norock -t iso9660 /tmp/syllable.iso /mnt/loop
>> (that was my command line, YMMV)
>>
>> So i think that you need to support rockridge extensions to see the
>> for linux content.
>
> Yup, that was it.
>
> So anyone feels like hacking rockridge?  :-)

Hi,

Rockridge is supported in iso9660. However, the image file has three
namespaces, iso9660, joliet and rockridge. Currently, the priority is:

joliet > rockridge > iso9660

So only files in joliet is showed.

It's possible to change priority, but what if we need to access files
in the other namespace ? Perhaps we can control it with variables, for
example: disable_joliet, disable_rockridge, etc.


-- 
Bean


