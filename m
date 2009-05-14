Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M4iKD-0002Kn-Eq
	for mharc-grub-devel@gnu.org; Thu, 14 May 2009 17:18:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M4iKC-0002K5-Av
	for grub-devel@gnu.org; Thu, 14 May 2009 17:18:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M4iKB-0002Je-8q
	for grub-devel@gnu.org; Thu, 14 May 2009 17:18:43 -0400
Received: from [199.232.76.173] (port=51639 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M4iKA-0002JV-VW
	for grub-devel@gnu.org; Thu, 14 May 2009 17:18:42 -0400
Received: from qw-out-1920.google.com ([74.125.92.146]:44173)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1M4iKA-0002Af-My
	for grub-devel@gnu.org; Thu, 14 May 2009 17:18:42 -0400
Received: by qw-out-1920.google.com with SMTP id 4so1090266qwk.24
	for <grub-devel@gnu.org>; Thu, 14 May 2009 14:18:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=T0Or4c+tHgFrsJbuonScap4azuSvsmlQ/7MQmAmlA4M=;
	b=KL1MV2RucZnWPNpMvqyxvnNUfTP6K989k7iNR4rAB82jK2Y1ckG5DGID/E9bAwtx71
	UpNiCeHje/cxRj0ZZ79IVaAAzHjhiHqXYxhP/F25x/+g9t5XG0SxOE0pLizBTI2bzMOt
	gYj809zSw/OCUXt3ePG++wwSHimuqxuTjmzOE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=F1iFCF8bGp7bpbjTAui1FQXNkoEQFE0akEg7/q9cebJXujOSVqNlR6d0ZMVHSfwrFt
	jnE3eceE0RxgA93HOthDKYx67vYh6OpZBA+oixd1zK608mbUAKpM9h72fNq7c4QiKkG5
	9cMI3C5UHnlgQqojSdHySNlN4M5LQF5UvcKVI=
MIME-Version: 1.0
Received: by 10.220.73.9 with SMTP id o9mr4333828vcj.41.1242335919009; Thu, 14 
	May 2009 14:18:39 -0700 (PDT)
In-Reply-To: <3497C1B2-D191-48B1-9364-1882648F0C7E@mac.com>
References: <3497C1B2-D191-48B1-9364-1882648F0C7E@mac.com>
Date: Fri, 15 May 2009 07:18:38 +1000
Message-ID: <7abf96460905141418p694b3dc9qb90ef3f2a500c0d6@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Xserve specs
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
X-List-Received-Date: Thu, 14 May 2009 21:18:44 -0000

That's it?

I though that the Xserve's were meant to be really powerful...

On Fri, May 15, 2009 at 7:17 AM, Drew Rosen <drewsta@mac.com> wrote:
>
> Hi Guys.
> Here's our machines... Let us know if you have any more recommendations..=
.
> THANK U.
>
>
> Hardware Overview:
> =A0 Model Name: Xserve
> =A0 Model Identifier: Xserve1,1
> =A0 Processor Name: Dual-Core Intel Xeon
> =A0 Processor Speed: 2.66 GHz
> =A0 Number Of Processors: 2
> =A0 Total Number Of Cores: 4
> =A0 L2 Cache (per processor): 4 MB
> =A0 Memory: 4 GB
> =A0 Bus Speed: 1.33 GHz
> =A0 Boot ROM Version: XS11.0080.B00
> =A0 SMC Version: 1.11f5
> =A0 LOM Revision: 1.2.1
> =A0 Serial Number: G8652097V2Q
>
> Begin forwarded message:
>
> From: decoder <decoder@own-hero.net>
> Date: May 14, 2009 2:15:19 PM PDT
> To: The development of GRUB 2 <grub-devel@gnu.org>
> Subject: Re: latest grub for xserve tests
> Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
> decoder wrote:
>
> I've got an Xserve 2,1 to run with grub + a patch that phcoder wrote for =
me.
> I think it is in the SVN now though :)
>
> I have to correct this: as phcoder just told me on IRC, the patch isn't i=
n
> SVN yet, but I can provide you the patch:
> http://users.own-hero.net/~decoder/xserve21.patch
>
> Apply it against SVN revision 2194 then it should be working. Use a grub
> config as described in the ubuntu thread, if it doesn't work, I can give =
you
> mine as soon as I have access to it again :)
>
>
> Regards,
>
>
> Chris
>
>
>
>
>
>
> Drew Rosen wrote:
>
> Hi Everybody.
>
> Can someone give a newbie grub person some instructions / links for the
> latest/best grub to use in an attempt to get a linux OS running well on t=
he
> Apple Xserve Server MacIntel.
>
> Thanks!
>
>
> _______________________________________________
>
> Grub-devel mailing list
>
> Grub-devel@gnu.org
>
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
> ------------------------------------------------------------------------
>
> _______________________________________________
>
> Grub-devel mailing list
>
> Grub-devel@gnu.org
>
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


