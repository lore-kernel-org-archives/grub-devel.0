Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JElxa-0007S0-3a
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2008 08:36:10 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JElxZ-0007Rv-6J
	for grub-devel@gnu.org; Tue, 15 Jan 2008 08:36:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JElxW-0007Rj-D2
	for grub-devel@gnu.org; Tue, 15 Jan 2008 08:36:08 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JElxW-0007Rg-4l
	for grub-devel@gnu.org; Tue, 15 Jan 2008 08:36:06 -0500
Received: from py-out-1112.google.com ([64.233.166.182])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JElxV-0004oH-Uz
	for grub-devel@gnu.org; Tue, 15 Jan 2008 08:36:06 -0500
Received: by py-out-1112.google.com with SMTP id u52so2789718pyb.1
	for <grub-devel@gnu.org>; Tue, 15 Jan 2008 05:36:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=Eu/g+HrgIa66ej/Da5jAF5U1yD87pJwuUGO3CkZH57g=;
	b=S//8EmEQ30qiM12hfv/S52TkOfJDKR3y1oUg6s2iy6hZzv08B5S+x3rZKa2DZpbhqTSHUysv5KcdowlrkeQc04MFF5TGNESMIlQHLBva7a5dV7n6anqw8+ff8qDO/BqXl4Uqu+ZjoyxhJPidJYHCG7+Qe6HINk+KraPKwYPWqaE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=eIEfSKcLYgsu3LS9j0jNPHCFX5zLW8V8pHxA2usPGkaOo2NSOI4bpCzZuyuMUkWdntmtMAT8KPH20F4tNKZuKNu8+zYwFyQ8HaPPoaguwpsUs6kq9gmFGZwScIWpH2y7d0ZFoGvT424x/YbwpyUYfpGej00Guxucgab3060sE+Q=
Received: by 10.35.21.9 with SMTP id y9mr9210745pyi.11.1200404164928;
	Tue, 15 Jan 2008 05:36:04 -0800 (PST)
Received: by 10.35.110.12 with HTTP; Tue, 15 Jan 2008 05:36:04 -0800 (PST)
Message-ID: <ca0f59980801150536r37b1ece2hcdb5265ae28c42db@mail.gmail.com>
Date: Tue, 15 Jan 2008 21:36:04 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <8763xv1ckk.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980801090956r42856cfbjdc657d1cc4521d84@mail.gmail.com>
	<ca0f59980801120051k33abcf07wc7c387dde7dfa718@mail.gmail.com>
	<ca0f59980801130049w7f3ab6f9rfe17821510424d6e@mail.gmail.com>
	<874pdhh920.fsf@xs4all.nl>
	<ca0f59980801140836m429c1db6r9026b49dfb936a51@mail.gmail.com>
	<87abn74ajo.fsf@xs4all.nl> <20080115115237.GB31275@thorin>
	<87y7ar1dqn.fsf@xs4all.nl> <20080115122913.GI31275@thorin>
	<8763xv1ckk.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] jpeg image reader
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
X-List-Received-Date: Tue, 15 Jan 2008 13:36:09 -0000

On Jan 15, 2008 8:46 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> Robert Millan <rmh@aybabtu.com> writes:
>
> > On Tue, Jan 15, 2008 at 01:21:04PM +0100, Marco Gerards wrote:
> >> >>
> >> >> I do not think these algorithms can be copyrighted and are in the
> >> >> public domain?  Can you check this?
> >> >
> >> > Only actual code can be copyrighted.  Algorithms can only be patented.
> >> >
> >> > Copyright expires into public domain, but this is only theoretical since
> >> > they reform copyright law every 20 years to extend it.
> >> >
> >> > I think only patents actually expire in practice.
> >>
> >> What I meant was, that the code Bean used is public domain already.
> >> AFAIK that's not uncommon for reference implementations.
> >
> > It shouldn't be.  I wouldn't be too sure though.
>
> Bean will know :-)

I think copyright should not be the problem, the IJG's version can
practically be used in anyway you wanted.

-- 
Bean


