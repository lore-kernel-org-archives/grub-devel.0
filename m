Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MUS8j-00060n-8g
	for mharc-grub-devel@gnu.org; Fri, 24 Jul 2009 17:17:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MUS8g-0005zL-Cf
	for grub-devel@gnu.org; Fri, 24 Jul 2009 17:17:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MUS8b-0005yT-HW
	for grub-devel@gnu.org; Fri, 24 Jul 2009 17:17:13 -0400
Received: from [199.232.76.173] (port=54331 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MUS8b-0005yO-D3
	for grub-devel@gnu.org; Fri, 24 Jul 2009 17:17:09 -0400
Received: from mail-fx0-f216.google.com ([209.85.220.216]:62701)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MUS8a-0002NZ-Vn
	for grub-devel@gnu.org; Fri, 24 Jul 2009 17:17:09 -0400
Received: by fxm12 with SMTP id 12so1145552fxm.42
	for <grub-devel@gnu.org>; Fri, 24 Jul 2009 14:17:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=pmIxgVGxZaMJXyLutLuDGK0GB5Dks/uqGvz74Y8VAbc=;
	b=HG1OVAlyK5uRdQf8XU+A4nb5tp41nXxfVqTb3Ma7d0WDJCklq1RyF7+Gtr+q49NzXb
	Qv8rPkV26OtzHJZzl6Vm2ocl0pjK0e/DsKF6Iz3Bfau5jfmXMJZToPjZ3qNKgAdhzJOl
	oHnD1xpzSaU9CwFHZvau7lvRkD51ABRAdhSIU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=hYulbGNKs7X2AsG6EcMSQ53rk5Rj2CwHF4kyuAbyTv5J3/NdcOLwF42a9q6dKGL5Jw
	JPa9HYYJG70M/v0A472uhJbfEWI8g02OfG0ipsCLGzQamTCJBcUFB9ZiCrEpqb6AkpCB
	fpxYJ3IoouiAV9w+pLbQYdH4wRZydFXB4l96A=
MIME-Version: 1.0
Received: by 10.204.69.133 with SMTP id z5mr146808bki.163.1248470228133; Fri, 
	24 Jul 2009 14:17:08 -0700 (PDT)
In-Reply-To: <1248468960.6620.22.camel@mj>
References: <1248461206.3510.76.camel@fz.local> <1248466144.6620.16.camel@mj>
	<d7ead6de0907241337v2f4e44bfl5c86dff44f98d15d@mail.gmail.com>
	<1248468960.6620.22.camel@mj>
Date: Fri, 24 Jul 2009 23:17:08 +0200
Message-ID: <d7ead6de0907241417p281b8621if1ab9f8e3d02772@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [Fwd: Re: Bug#495949: grub-common: grub-probe segfaults]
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
X-List-Received-Date: Fri, 24 Jul 2009 21:17:15 -0000

On Fri, Jul 24, 2009 at 10:56 PM, Pavel Roskin<proski@gnu.org> wrote:
> On Fri, 2009-07-24 at 22:37 +0200, Vladimir 'phcoder' Serbinenko wrote:
>
>> Actualy I already fixed this in my patch for installing on
>> partitionless devices. Since there were no oppositions I'll commit it
>
> OK, go ahead. =A0I just realized that your patch is a subset of my patch,
> so it would be fair if you apply your part under your name.
I'm not that credit-seeker. I comitted my patch before I saw your
message and the goal was to avoid work duplication
> =A0Just please
> use a better description in the ChangeLog.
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



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


