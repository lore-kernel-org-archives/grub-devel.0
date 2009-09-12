Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MmTzp-0003Qr-CQ
	for mharc-grub-devel@gnu.org; Sat, 12 Sep 2009 10:54:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MmTzo-0003QK-3N
	for grub-devel@gnu.org; Sat, 12 Sep 2009 10:54:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MmTzj-0003NZ-Gj
	for grub-devel@gnu.org; Sat, 12 Sep 2009 10:54:35 -0400
Received: from [199.232.76.173] (port=39157 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MmTzj-0003NU-Br
	for grub-devel@gnu.org; Sat, 12 Sep 2009 10:54:31 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:53799)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1MmTzi-0006vd-Sr
	for grub-devel@gnu.org; Sat, 12 Sep 2009 10:54:31 -0400
Received: by fxm26 with SMTP id 26so1384367fxm.42
	for <grub-devel@gnu.org>; Sat, 12 Sep 2009 07:54:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Ov3+v7YX6rR4dpuwByI/P8jDi0biFKhHgjMv9qZnNUw=;
	b=qpoXptww5MGqV0zB5+JYmmz5oAeb8St/Y3bgXK+4kNFCTRp9bejZOTDR4JiWZoYRXa
	HzguNYQHI7V/9i7ZK9QkTYEDwafDJSoFss/d4LJeooO++4HNyHygafG7Rpe8zxlRjav6
	Trv0Vnzb2CbTs4ED+TYIq5jK8uGqpU2gxHMtA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=GBHv9+f/02bGX3/EIpTafmj96ddJUexXrI9XKWOBPUYvNlXSSPPpBMNhjrQjKMwJzO
	6GSfGdReiqrDHRzK8fQm4zbbdVhcedL0RjpjMVmnvwvkB2/VrC/Z5FzhN6JHl3q8mT09
	5ZNSbHlv6oMvsvmnkr+lbI/49BBnNLv8KyCyk=
MIME-Version: 1.0
Received: by 10.239.183.37 with SMTP id s37mr184761hbg.90.1252767268733; Sat, 
	12 Sep 2009 07:54:28 -0700 (PDT)
In-Reply-To: <1252705386.2616.3.camel@mj>
References: <20090902110141.GR13423@riva.ucam.org>
	<20090903143323.GH6656@thorin> <20090903145243.GZ13423@riva.ucam.org>
	<20090903150859.GA18316@thorin> <1252705386.2616.3.camel@mj>
Date: Sat, 12 Sep 2009 09:54:28 -0500
Message-ID: <2e59e6970909120754n49b7ba6pa4a484fe6b8da782@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] save_env variable_name=value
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
X-List-Received-Date: Sat, 12 Sep 2009 14:54:36 -0000

On Fri, Sep 11, 2009 at 4:43 PM, Pavel Roskin <proski@gnu.org> wrote:
> On Thu, 2009-09-03 at 17:08 +0200, Robert Millan wrote:
>
>> Pavel, please comment on this when you can. =C2=A0It seems to me that do=
ing it
>> in grub-mkconfig would require less ad-hoc code in loadenv.mod and make =
it
>> more efficient.
>
> I don't see how grub-mkconfig could compensate for a missing feature in
> save_env. =C2=A0Perhaps I'm missing the context here.

AFAICT, it's grub.cfg that has to work around using two commands instead of=
 one.

Therefore grub-mkconfig has to generate a longer grub.cfg (not sure
how this makes grub-mkconfig uglier), but that's an incomplete
assessment.  There's also a different burden placed on user-edited
configs and usage of the grub console, correct?

I don't think that the suggestion was meant to save a few bytes in
grub-mkconfig.  I think it was suggesting a nicer interface for users
working in the console.

>
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


