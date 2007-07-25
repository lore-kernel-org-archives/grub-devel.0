Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IDgO0-0005kQ-3U
	for mharc-grub-devel@gnu.org; Wed, 25 Jul 2007 08:54:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IDgNx-0005jQ-M3
	for grub-devel@gnu.org; Wed, 25 Jul 2007 08:54:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IDgNw-0005j9-1Q
	for grub-devel@gnu.org; Wed, 25 Jul 2007 08:54:36 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IDgNv-0005j3-Sw
	for grub-devel@gnu.org; Wed, 25 Jul 2007 08:54:35 -0400
Received: from wx-out-0506.google.com ([66.249.82.224])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <slightlyunconventional@gmail.com>)
	id 1IDgNv-00047l-FM
	for grub-devel@gnu.org; Wed, 25 Jul 2007 08:54:35 -0400
Received: by wx-out-0506.google.com with SMTP id s7so165100wxc
	for <grub-devel@gnu.org>; Wed, 25 Jul 2007 05:54:35 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:sender:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references:x-google-sender-auth;
	b=j9b43NityX5/j2eakFZh4e/fI5k+7ukMKWr0ThvkWozxj8DduO6H1z/MinnPIkTr8pRJZclPHo7ZPgeLBWbYgjLQacUlu3Mw6T3r33I2HnyvvpHVhIND3W9dUWzv7onlMeeYXH2f3r6BeuJUZPr8KCyKdt0maYkiQI2H/DqUbHA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:sender:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references:x-google-sender-auth;
	b=VP8Ilix07L6nlZ3luHxR0oNLwS2RYdI6kMLSxoDKiQ5uPr96XYmDcE0c8pOiSKlUce19nLFKWRKRLNHCuv6unCKOjU9iv/82CeunNTXXzBNNYX1Ir8BR7Bs3yoJJO0D/focn6kjoAFQyHvYsevnPht0FSXUz/IlxBQhqGJi4GAs=
Received: by 10.90.29.18 with SMTP id c18mr335189agc.1185368074952;
	Wed, 25 Jul 2007 05:54:34 -0700 (PDT)
Received: by 10.90.34.12 with HTTP; Wed, 25 Jul 2007 05:54:34 -0700 (PDT)
Message-ID: <fb412d760707250554k1edbd40bw56c30047080a8e4@mail.gmail.com>
Date: Wed, 25 Jul 2007 07:54:34 -0500
From: "Hollis Blanchard" <hollis@penguinppc.org>
Sender: slightlyunconventional@gmail.com
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20070725100323.GA28527@coresystems.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <9f50a7a00707070853i459cfe90h7f2c2c51d7123266@mail.gmail.com>
	<87lkdsccco.fsf@lab.ossystems.com.br>
	<9f50a7a00707080125x37f55b59t27300292bb085be7@mail.gmail.com>
	<87d4ykfu8c.fsf@xs4all.nl>
	<9f50a7a00707241104h5c518500yb6337a4e4ff53f5@mail.gmail.com>
	<877iooajxy.fsf@xs4all.nl> <20070725100323.GA28527@coresystems.de>
X-Google-Sender-Auth: ce9bef9e88bd89cc
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: [RFC] [PATCH] Add multiboot 2 capabilities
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
X-List-Received-Date: Wed, 25 Jul 2007 12:54:37 -0000

On 7/25/07, Stefan Reinauer <stepan@coresystems.de> wrote:
> * Marco Gerards <mgerards@xs4all.nl> [070725 11:53]:
> > "Jerone Young" <jerone@gmail.com> writes:
> >
> > > I'm going to submit a new patch shortly. I'll also check it in. So it
> > > will not suffer from code rot :-) Need to make sure some stuff works
> > > on ppc then it'll be in. Probably tonight or tomorrow.
> >
> > Great to have multiboot2!  Having multiboot2 on the PPC was actually
> > the main reason I started working on GRUB 2 in the first place.
> >
> > You didn't leave me much time to go over it ;-).  Do you want me to
> > review it so you can fix up the GCS issues in CVS or did you take care
> > of these issues already? :-)
>
> Will grub2 still be able to boot multiboot(1) binaries on x86?

Yes, it supported this before the multiboot2 commit, and it still
supports it now. In fact Jerone did work to make it all
user-invisible: the same "multiboot" command will automatically select
the appropriate loader type (either mb1 or mb2), and the same "module"
command will behave according to the multiboot kernel type.

-Hollis


