Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IGI5a-0007z9-Ld
	for mharc-grub-devel@gnu.org; Wed, 01 Aug 2007 13:34:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IGI5Z-0007yk-4M
	for grub-devel@gnu.org; Wed, 01 Aug 2007 13:34:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IGI5X-0007yY-J0
	for grub-devel@gnu.org; Wed, 01 Aug 2007 13:34:23 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IGI5X-0007yV-EJ
	for grub-devel@gnu.org; Wed, 01 Aug 2007 13:34:23 -0400
Received: from wr-out-0506.google.com ([64.233.184.228])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <slightlyunconventional@gmail.com>)
	id 1IGI5X-0000oX-2A
	for grub-devel@gnu.org; Wed, 01 Aug 2007 13:34:23 -0400
Received: by wr-out-0506.google.com with SMTP id i30so104964wra
	for <grub-devel@gnu.org>; Wed, 01 Aug 2007 10:34:22 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:sender:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references:x-google-sender-auth;
	b=jXOEIlGv128wSxgMjJrh8pt2fZlPPKZic250PKS74hZfPVg6CMpb2fYcPxg1H607xSqrc8nq7SBoVNJ/HME55t5b5jy6LGpmY9J7bu8oIsQ5J1K1zsUvarwMM3M03v2R/qr1Ad3h902cbm8LiWc9d2P6eLHBzesD+iPH+yuINg0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:sender:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references:x-google-sender-auth;
	b=LREhM4igsCLjqkvchDQOTDfgtwuk9EYaHmteYba2y14v72Pb7HrUEvMZR4a5cHKwdqIgeyaS8B4USx76KsUPRxL2PPEOZaJtkNW3IkesUY/j2Xv3XifkEocE/D0C49k+pqygLm0RI++nIREzbkussfYkoLIylfzLAD9qCQFmwPk=
Received: by 10.90.102.20 with SMTP id z20mr930071agb.1185989662035;
	Wed, 01 Aug 2007 10:34:22 -0700 (PDT)
Received: by 10.90.100.13 with HTTP; Wed, 1 Aug 2007 10:34:21 -0700 (PDT)
Message-ID: <fb412d760708011034l26550f33t1486179d6644b147@mail.gmail.com>
Date: Wed, 1 Aug 2007 12:34:21 -0500
From: "Hollis Blanchard" <hollis@penguinppc.org>
Sender: slightlyunconventional@gmail.com
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20070731194232.GA19385@aragorn>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20070725200805.GA17393@aragorn> <20070727080500.GA17986@aragorn>
	<20070727103310.GA1539@powerlinux.fr>
	<20070727191514.GA3461@aragorn>
	<20070729193011.GA7033@aragorn> <20070730201138.GA27359@aragorn>
	<fb412d760707301535x501fe4c2qf2487dffc7c9c25d@mail.gmail.com>
	<20070731143823.GA16557@aragorn>
	<fb412d760707310855n31bdeea5j6e1201d2c9d6e9fe@mail.gmail.com>
	<20070731194232.GA19385@aragorn>
X-Google-Sender-Auth: 4742c49d94143a91
X-Detected-Kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: [PATCH] efika memory issues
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
X-List-Received-Date: Wed, 01 Aug 2007 17:34:25 -0000

On 7/31/07, Robert Millan <rmh@aybabtu.com> wrote:
> On Tue, Jul 31, 2007 at 10:55:09AM -0500, Hollis Blanchard wrote:
> > I think the simplest solution will be to allocate Efika's heap high,
> > as we talked about earlier. If the first "available" region is above
> > 4MB, just reserve 4MB and don't worry about where it is. In general we
> > should try to keep 4MB free, but at the end of the day it's Efika's
> > fault and probably won't be a big deal for them anyways.
>
> Ok, let's do that.  But what do we do if the first available region is
> just a few kBs below 4MB?  Or if it's just too small?  I think we need to
> determine what is the minimum heap size we want to accept, such that the
> ability to keep 4MB free still compensates having a small heap.
>
> Any suggestion?

Yup, it's a pain. Here's one idea: set a "GET_HEAP_FROM_WHEREVER"
flag, then later do
  if (GET_HEAP_FROM_WHEREVER) {
    grub_addr_t heap_addr;
    grub_ieee1275_claim(0, MIN_HEAP_SIZE, 4, &heap_addr);
  }

That will ask firmware to find us a suitable area of memory.and return
the address. It might even work.

We could try doing that in all situations, except:
- this method isn't often used, so firmwares can have bugs here
- if MIN_HEAP_SIZE were small enough (e.g. 2MB), it would mean we
probably would still have 4MB+ free. However, that depends on the size
of the modules. I would hate to document "oh, if you can't load your
OS, try using fewer GRUB modules." On the other hand, we already have
this problem to some extent: if our modules are too large, we will
fail to allocate any heap. So maybe this isn't a practical concern.

-Hollis


