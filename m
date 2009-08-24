Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfjQo-00055V-Hg
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 19:58:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfjQm-00053S-Vw
	for grub-devel@gnu.org; Mon, 24 Aug 2009 19:58:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfjQi-0004rk-82
	for grub-devel@gnu.org; Mon, 24 Aug 2009 19:58:32 -0400
Received: from [199.232.76.173] (port=41355 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfjQi-0004rc-16
	for grub-devel@gnu.org; Mon, 24 Aug 2009 19:58:28 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:55529)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfjQh-0004IB-K7
	for grub-devel@gnu.org; Mon, 24 Aug 2009 19:58:27 -0400
Received: by fxm26 with SMTP id 26so2325197fxm.42
	for <grub-devel@gnu.org>; Mon, 24 Aug 2009 16:58:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=DZbczscwaSMMd+c0SWAR38iUbcX6qXpBT1h9y2RWRiU=;
	b=bfVOq+34k8Flq0BwHvi6RLh4GiHy+JGAozQSk1ye2RISp/+GoQRll4AEFe1Fu4S1Fk
	TtPAqqdOELXfc1WT02DHAU2WHuM62WI5LyYqnPGR7DYonCf+TTChONb3b1Ojeve5P7wP
	LW7tsZ0IBr6aI8RrVOG+z1Y+XG7YF/pwc+ytM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=tyWKmqgPrIr96KIHldB3s4eiYK9/avjPm8sRFnEk705UeeH9la82ulRNmYlrNYVNAX
	ycAMd7Q82nU4ZC/GtJotU6C1aTGWcT0jo7aXLYm6KDCuYp2bRKGzt1SGZannoIkY20mh
	IeXPM5KW8qjy8O3O4VaxZhwQHlyaTjTyf1jA0=
MIME-Version: 1.0
Received: by 10.204.34.203 with SMTP id m11mr1893320bkd.79.1251158306511; Mon, 
	24 Aug 2009 16:58:26 -0700 (PDT)
In-Reply-To: <20090824223611.GB25093@thorin>
References: <20090605173640.GW7367@riva.ucam.org>
	<d7ead6de0906051055k16a46bd9vbcbcd7f0abd31eb0@mail.gmail.com>
	<153689213.20090605201753@gmail.com>
	<1248619241.25072.19.camel@fz.local>
	<d7ead6de0907260920w23aae8ebn8a3aaf051bc590a@mail.gmail.com>
	<d7ead6de0907261429l1d3947c9w7462f2bd51458b5a@mail.gmail.com>
	<20090820164444.GB2856@thorin>
	<d7ead6de0908210430ue83861fk412b7ded9cad4bb4@mail.gmail.com>
	<20090823101446.GA4130@thorin> <20090824223611.GB25093@thorin>
Date: Tue, 25 Aug 2009 01:58:26 +0200
Message-ID: <d7ead6de0908241658t3e8754a6t812d9e103c8d5a4@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Re[2]: 'password' command in GRUB 2?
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
X-List-Received-Date: Mon, 24 Aug 2009 23:58:33 -0000

On Tue, Aug 25, 2009 at 12:36 AM, Robert Millan<rmh@aybabtu.com> wrote:
>
> I had a look at grub_cmdline_get(), and it would need some restructuring =
in
> order not to enforce static allocation. =A0I admit it doesn't make sense =
to
> put this patch on hold because of it.
>
> Vladimir, please go ahead with your latest patch. =A0I will try to change
> grub_cmdline_get() semantics later if I get some time.
>
Comitted. Beware that it needs more review and testing before
considering it somewhat secure (well we don't really need to be more
secure than firmware password unless we're firmware).
Additionally using plaintext support (currently the only supported) is
a bad practise. I'll look if I have time to implement a form of
cryptographic password (e.g. scrypt) before 1.97 freeze.
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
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


