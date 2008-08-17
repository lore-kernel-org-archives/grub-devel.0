Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KUjra-0005ip-Mt
	for mharc-grub-devel@gnu.org; Sun, 17 Aug 2008 11:08:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KUjrZ-0005iA-Ba
	for grub-devel@gnu.org; Sun, 17 Aug 2008 11:08:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KUjrX-0005hA-CD
	for grub-devel@gnu.org; Sun, 17 Aug 2008 11:08:12 -0400
Received: from [199.232.76.173] (port=43839 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KUjrX-0005h6-9q
	for grub-devel@gnu.org; Sun, 17 Aug 2008 11:08:11 -0400
Received: from ti-out-0910.google.com ([209.85.142.185]:44306)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KUjrW-0002Uk-Em
	for grub-devel@gnu.org; Sun, 17 Aug 2008 11:08:10 -0400
Received: by ti-out-0910.google.com with SMTP id u5so701606tia.10
	for <grub-devel@gnu.org>; Sun, 17 Aug 2008 08:08:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=tv/MtCHFQwKpwEy0KfIXwKhuOP9XgiL94eek45S2RNE=;
	b=TPKLy36n8+Ng/3Cwk8t2GSFFkXK5NUj+g9h3RsxYjizRupCFsl9j7Sl56unaaEduuO
	hSZ3vUTdmmhSFlbr5uwi+5o5yrVlvXRLyK51WEeauuc8oivzXLWb0bXQlIBAbZF9JHui
	hstz6zR070vDvLNvsJZMYz2VhAI7s/oWTpnbo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=BBx/8IZQ/pxS1OpAvtgKHYCNMclHMiPC/oi4e4z9Z6xahfi7PVAbsGJHfQAxE90m8w
	4oXMWfSm6pfKIbsU4l1YvxaPhYP9juC6pFNTPjsfNRTsCwVNaZEDdCbWc54ojsuWv9On
	EggJYGWYy4aPN5CwnvcyNZNec0tRJY/MvQPQE=
Received: by 10.110.21.4 with SMTP id 4mr4582499tiu.28.1218985688739;
	Sun, 17 Aug 2008 08:08:08 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 17 Aug 2008 08:08:07 -0700 (PDT)
Message-ID: <ca0f59980808170808s71436447m5d410aab1e9c8570@mail.gmail.com>
Date: Sun, 17 Aug 2008 23:08:07 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080817145234.GA9153@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980808111313r39eb54dx4c85071c751840ee@mail.gmail.com>
	<20080811203024.GA6883@thorin>
	<ca0f59980808120449s61abd11iefb197cd3b1672d5@mail.gmail.com>
	<87skt99qn4.fsf@xs4all.nl>
	<ca0f59980808131143x1a0949c3s64bef6cea7ba566a@mail.gmail.com>
	<ca0f59980808131301x62309de6r4e9dde1566eba5b4@mail.gmail.com>
	<ca0f59980808160207t2752631foc20d853a722ed704@mail.gmail.com>
	<20080816121654.GA6334@thorin>
	<ca0f59980808160820s3ad19740pef46a7c43c172b61@mail.gmail.com>
	<20080817145234.GA9153@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Split of raid scan code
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
X-List-Received-Date: Sun, 17 Aug 2008 15:08:13 -0000

On Sun, Aug 17, 2008 at 10:52 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sat, Aug 16, 2008 at 11:20:04PM +0800, Bean wrote:
>> On Sat, Aug 16, 2008 at 8:16 PM, Robert Millan <rmh@aybabtu.com> wrote:
>> > On Sat, Aug 16, 2008 at 05:07:00PM +0800, Bean wrote:
>> >> Hi,
>> >>
>> >> This new patch seperates raid5 and raid6 recover code from raid.c, and
>> >> place them in module raid5rec.mod and raid6rec.mod. The recover code
>> >> is only needed when some of the disk are missing or corrupted, which
>> >> is not common. But raid.c is installed to mbr, so size is important.
>> >> If there is enough room in mbr for the extra module, they can use
>> >> --modules option in grub-install to add these modules.
>> >
>> > I find this scary in the sense that users need to know about these modules
>> > to get the benefit of recovery, and even then, they also need to know they
>> > are affected by this problem when they install GRUB (since otherwise they
>> > won't be able to bootstrap).
>> >
>> > Is it possible to detect whether recover code will be needed when grub-install
>> > is run, and then either add the extra modules or abort with an error?
>>
>> Hi,
>>
>> grub-probe don't use the recover module, so if it have problem at
>> install time, user would know about it (error message would be
>> "raid5rec not loaded").
>
> Sounds fine to me.  But the error message is too cryptic IMHO.  Consider the
> situation in which user was running grub-install and sees this error.
> Shouldn't we tell her to fix the RAID instead?

Hi,

How about "please load raid5rec.mod to enable raid5 recovery" ?

-- 
Bean


