Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MLNIn-0007tk-Pg
	for mharc-grub-devel@gnu.org; Mon, 29 Jun 2009 16:18:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MLNIl-0007tX-Il
	for grub-devel@gnu.org; Mon, 29 Jun 2009 16:18:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MLNIg-0007tC-V5
	for grub-devel@gnu.org; Mon, 29 Jun 2009 16:18:07 -0400
Received: from [199.232.76.173] (port=45506 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MLNIg-0007t9-Qv
	for grub-devel@gnu.org; Mon, 29 Jun 2009 16:18:02 -0400
Received: from mail-ew0-f208.google.com ([209.85.219.208]:56273)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MLNIg-0005x8-Gm
	for grub-devel@gnu.org; Mon, 29 Jun 2009 16:18:02 -0400
Received: by ewy4 with SMTP id 4so3351809ewy.42
	for <grub-devel@gnu.org>; Mon, 29 Jun 2009 13:18:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Mp97HxxDIpW0XXW2hYBajm5gKwr2ww4gbTSzpKUFO2g=;
	b=S4fnQLToI0j3KLqaX4qIqSnXr1g63P7SfRQSXTlLYW2I+BYGstb5x9GjW7BU+sDNDk
	5slwZ0CPn+RVvZLCIqIfmK8ZomzEWnYIlYIY5eIQ7gq1VzFnAaZjPsvvfsaC5cgpe+bk
	oG8MHmh1t2Ov6fhzGiMHZyDpvCqjlNBCkiJNQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=DA0MEVEoaN2Lhn4gjF51UDWSL5ORVgLilevzf+t1owzBaIK/lsxBAhjYbXkG2cayHz
	OALlo4ezVpZhmVuQHTVo2z771xAsgTnE1eXMltfpxf1CgrXaElWNg9MFB1fhD/3vixcy
	W7PlBWPVQaSWfwsxI4qOnYf+DRjemyocVAFO4=
MIME-Version: 1.0
Received: by 10.210.37.16 with SMTP id k16mr95258ebk.7.1246306681550; Mon, 29 
	Jun 2009 13:18:01 -0700 (PDT)
In-Reply-To: <20090629134900.GC20463@thorin>
References: <20090627121216.GA29067@thorin> <1246248556.22661.24.camel@mj>
	<20090629134900.GC20463@thorin>
Date: Mon, 29 Jun 2009 22:18:01 +0200
Message-ID: <d7ead6de0906291318v33ab2ed0l83eb1497c34180bc@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] export -boot parameter as qemu_boot{0,1,2}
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
X-List-Received-Date: Mon, 29 Jun 2009 20:18:07 -0000

On Mon, Jun 29, 2009 at 3:49 PM, Robert Millan<rmh@aybabtu.com> wrote:
>> We actually agreed
>> a while ago that they are bad, but nobody had time to remove them.
>
> I didn't participate in that discussion. =A0Did Marco and Okuji agree wit=
h this?
No. It didn't really end in a clear consesus either (partially:
everybody agreed to remove trampolines). IMO there is nothing bad in
nested function as long as they don't generate trampolines.
>
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


