Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MGVza-0003C4-0j
	for mharc-grub-devel@gnu.org; Tue, 16 Jun 2009 06:34:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MGVzY-0003Bn-HM
	for grub-devel@gnu.org; Tue, 16 Jun 2009 06:34:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MGVzT-00039S-I9
	for grub-devel@gnu.org; Tue, 16 Jun 2009 06:34:11 -0400
Received: from [199.232.76.173] (port=39875 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MGVzT-00039N-8M
	for grub-devel@gnu.org; Tue, 16 Jun 2009 06:34:07 -0400
Received: from mail-fx0-f216.google.com ([209.85.220.216]:38409)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MGVzS-00053K-Kv
	for grub-devel@gnu.org; Tue, 16 Jun 2009 06:34:07 -0400
Received: by fxm12 with SMTP id 12so2408660fxm.42
	for <grub-devel@gnu.org>; Tue, 16 Jun 2009 03:34:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=VDWcaOBQKmRaYoBcsgir5fiuph1RkguF14JZbZl+GA0=;
	b=ihiJa+Xek1cUwnHN+piy/uz9SGjWuW2wx8qWezfVxe/Fq12esWn5jKf1Spod4BqGjI
	iwMvWK99wMQOQhQtQ9jgOMRlpAbvm2ofC6YctoCuhE12fBAvHL/CVbi+xlvh+FSk3qzS
	aDVb8a78KD7oVmBNoO4r7V8JKbxVyuCBGv5/8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=J+sk2+iW5EfjUdw9BiagcwQjJbrrzFo0YPXG1s1VPDtKhu7R8Hbx59vJQQfQ9o4hLg
	lQ4MK5vsEpRMJUxfSFjGWD/kv6Ivy32MSuT2eN+QncNVqRtPnWrxkZQ5JHo2ANLGnl5h
	vlPXGLK+NfJLIJFcAyjVXUI769Jdwxd14pDTw=
MIME-Version: 1.0
Received: by 10.204.62.68 with SMTP id w4mr8095149bkh.93.1245148444456; Tue, 
	16 Jun 2009 03:34:04 -0700 (PDT)
In-Reply-To: <1245113962.27324.4.camel@mj>
References: <d7ead6de0905300744v64b3e62dg5baeca1a42ac578b@mail.gmail.com>
	<1245113962.27324.4.camel@mj>
Date: Tue, 16 Jun 2009 12:34:04 +0200
Message-ID: <d7ead6de0906160334q1f5ba493o2927ac6aa4b2c26b@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636c92477b97761046c74b68a
X-detected-operating-system: by monty-python.gnu.org: Error: [-] ERROR:
	/var/run/p0f.sock: Connection refused
Subject: Re: [PATCH 4/18] Simplify sed script and make awk script more robust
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
X-List-Received-Date: Tue, 16 Jun 2009 10:34:12 -0000

--001636c92477b97761046c74b68a
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Tue, Jun 16, 2009 at 2:59 AM, Pavel Roskin <proski@gnu.org> wrote:

> On Sat, 2009-05-30 at 16:44 +0200, Vladimir 'phcoder' Serbinenko wrote:
> > sed on apple's platform is more limited here is workaround. awk needs
> > a check not to make module depend on itself in some cases
>
> Sorry for not being able to review this series earlier.  This patch
> doesn't seem to be properly explained.  It's not clear is you are
> simplifying the expression without loss in functionality or you chose to
> ignore some cases.

I simplify without the loss of functionality. First simplification is to
split a sed expression using (*|*) construction into two expressions and the
second is not to care about trailing /. Even if it's nicer to avoid double /
in filenames I believe it isn't a problem for any system

>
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



-- 
Regards
Vladimir 'phcoder' Serbinenko

--001636c92477b97761046c74b68a
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Tue, Jun 16, 2009 at 2:59 AM, Pavel R=
oskin <span dir=3D"ltr">&lt;<a href=3D"mailto:proski@gnu.org">proski@gnu.or=
g</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"borde=
r-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-le=
ft: 1ex;">
<div class=3D"im">On Sat, 2009-05-30 at 16:44 +0200, Vladimir &#39;phcoder&=
#39; Serbinenko wrote:<br>
&gt; sed on apple&#39;s platform is more limited here is workaround. awk ne=
eds<br>
&gt; a check not to make module depend on itself in some cases<br>
<br>
</div>Sorry for not being able to review this series earlier. =A0This patch=
<br>
doesn&#39;t seem to be properly explained. =A0It&#39;s not clear is you are=
<br>
simplifying the expression without loss in functionality or you chose to<br=
>
ignore some cases.</blockquote><div>I simplify without the loss of function=
ality. First simplification is to split a sed expression using (*|*) constr=
uction into two expressions and the second is not to care about trailing /.=
 Even if it&#39;s nicer to avoid double / in filenames I believe it isn&#39=
;t a problem for any system<br>
</div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb=
(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><br>
<br>
--<br>
Regards,<br>
Pavel Roskin<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladimir &#3=
9;phcoder&#39; Serbinenko<br>

--001636c92477b97761046c74b68a--


