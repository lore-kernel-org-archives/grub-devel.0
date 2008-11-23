Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L4LnY-0001Kd-Al
	for mharc-grub-devel@gnu.org; Sun, 23 Nov 2008 15:43:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L4LnV-0001KI-Nc
	for grub-devel@gnu.org; Sun, 23 Nov 2008 15:43:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L4LnU-0001K5-6B
	for grub-devel@gnu.org; Sun, 23 Nov 2008 15:43:12 -0500
Received: from [199.232.76.173] (port=35230 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L4LnU-0001K2-0I
	for grub-devel@gnu.org; Sun, 23 Nov 2008 15:43:12 -0500
Received: from wf-out-1314.google.com ([209.85.200.171]:13197)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jdshewey@gmail.com>) id 1L4LnT-0004dp-L1
	for grub-devel@gnu.org; Sun, 23 Nov 2008 15:43:11 -0500
Received: by wf-out-1314.google.com with SMTP id 28so1846579wfc.24
	for <grub-devel@gnu.org>; Sun, 23 Nov 2008 12:43:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=YfmY97GjhlyKu6ux964ogPaqjdr37wcECWlVbgwKG/A=;
	b=rDTwUwI6iqZ6gPVcXxH8IGJY0zg4vs1D4HbZQao5oRS4nOW3RoJuGgNXs5m21PLVtM
	Jb57/0olIxBvLjm93An6h0c2+c9BnbrcEwbwZk4UhP73INhPtFz02c58Bfyvsamb8HFx
	GnS0vSTMAmyXtFuXSHdId39sPQBBLmPzPW+zQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=kef1KYi6G5XwJQAXJlib+VSG3gjt1bO8IgTB/l06Fm3QsmvAHe+hRdMI5J0Leh7CLL
	L6G+fOONHx5kRexonNhl+8wMGPHUmnybedXNFLNjhZ+d95fieXC10iL307USTdLxS5xT
	koMeVEQnigxAsM8HGJyJeBmH/s/hFgKptPyRM=
Received: by 10.142.83.4 with SMTP id g4mr1307307wfb.156.1227472989505;
	Sun, 23 Nov 2008 12:43:09 -0800 (PST)
Received: by 10.142.169.19 with HTTP; Sun, 23 Nov 2008 12:43:09 -0800 (PST)
Message-ID: <da3a2a260811231243td76ebb4u6b51967d91b5d47f@mail.gmail.com>
Date: Sun, 23 Nov 2008 15:43:09 -0500
From: "James Shewey" <jdshewey@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <200811221851.38569.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_139839_5392447.1227472989493"
References: <511f47f50811190123m70b70b96l7bfb74f0fd20bcd1@mail.gmail.com>
	<511f47f50811200510w3596865ei4188225038f28b8a@mail.gmail.com>
	<1227198042.10629.6.camel@dv> <200811221851.38569.okuji@enbug.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [OT] made a blog post about grub 1.96+20080724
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
X-List-Received-Date: Sun, 23 Nov 2008 20:43:14 -0000

------=_Part_139839_5392447.1227472989493
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

This is the beauty of open source. If you think there is a problem, you can
jump in and contribute by fixing the problem...

On Sat, Nov 22, 2008 at 12:51 PM, Yoshinori K. Okuji <okuji@enbug.org>wrote:

> On Thursday 20 November 2008 17:20:42 Pavel Roskin wrote:
> > On Thu, 2008-11-20 at 18:40 +0530, shirish wrote:
> > > Hi all,
> > >  Made it to the level I could understand
> > >
> > >
> http://flossexperiences.wordpress.com/2008/11/19/jaunty-and-grub2/#more-2
> > >69
> > >
> > > There are 2 issues though which I hope came out as well :-
> > >
> > > a. There is absolute lack of documentation about how and what a user
> > > is supposed to do.
> > > b. This should not be how an end-user should be doing this. I hope
> > > there is an emergence of a single or multiple GUI tools which lets
> > > end-users touch the /etc/init.d/grub and /etc/default/grub files and
> > > update the boot-loader.
> > >
> > > Suggestions, improvements are invited :)
> >
> > I believe blog posts are not supposed to be reviewed and refined,
> > especially by the developers.  Their time would be better spent on
> > writing documentation and improving the code.
> >
> > If you want to participate in the documentation efforts, I suggest that
> > you have a look at the GRUB wiki: http://grub.enbug.org/
>
> I agree.
>
> IMO, if one thinks that the lack of documentation is a problem, he should
> make
> it himself, rather than just complaining. A lot of information is already
> piled up onto the GRUB wiki and this mailing list, so anybody can achieve
> this work.
>
> (Honestly, I am very pessimistic about this, because of my experience in
> GRUB
> Legacy. In this case, many people only complained continuously for years,
> although they could do themselves. So I had to write the manual myself,
> merely because I was too tired to see those people any more.)
>
> Regards,
> Okuji
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

------=_Part_139839_5392447.1227472989493
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

This is the beauty of open source. If you think there is a problem, you can jump in and contribute by fixing the problem...<br><br><div class="gmail_quote">On Sat, Nov 22, 2008 at 12:51 PM, Yoshinori K. Okuji <span dir="ltr">&lt;<a href="mailto:okuji@enbug.org">okuji@enbug.org</a>&gt;</span> wrote:<br>
<blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">On Thursday 20 November 2008 17:20:42 Pavel Roskin wrote:<br>
&gt; On Thu, 2008-11-20 at 18:40 +0530, shirish wrote:<br>
&gt; &gt; Hi all,<br>
&gt; &gt; &nbsp;Made it to the level I could understand<br>
&gt; &gt;<br>
&gt; &gt; <a href="http://flossexperiences.wordpress.com/2008/11/19/jaunty-and-grub2/#more-2" target="_blank">http://flossexperiences.wordpress.com/2008/11/19/jaunty-and-grub2/#more-2</a><br>
&gt; &gt;69<br>
&gt; &gt;<br>
&gt; &gt; There are 2 issues though which I hope came out as well :-<br>
&gt; &gt;<br>
&gt; &gt; a. There is absolute lack of documentation about how and what a user<br>
&gt; &gt; is supposed to do.<br>
&gt; &gt; b. This should not be how an end-user should be doing this. I hope<br>
&gt; &gt; there is an emergence of a single or multiple GUI tools which lets<br>
&gt; &gt; end-users touch the /etc/init.d/grub and /etc/default/grub files and<br>
&gt; &gt; update the boot-loader.<br>
&gt; &gt;<br>
&gt; &gt; Suggestions, improvements are invited :)<br>
&gt;<br>
&gt; I believe blog posts are not supposed to be reviewed and refined,<br>
&gt; especially by the developers. &nbsp;Their time would be better spent on<br>
&gt; writing documentation and improving the code.<br>
&gt;<br>
&gt; If you want to participate in the documentation efforts, I suggest that<br>
&gt; you have a look at the GRUB wiki: <a href="http://grub.enbug.org/" target="_blank">http://grub.enbug.org/</a><br>
<br>
I agree.<br>
<br>
IMO, if one thinks that the lack of documentation is a problem, he should make<br>
it himself, rather than just complaining. A lot of information is already<br>
piled up onto the GRUB wiki and this mailing list, so anybody can achieve<br>
this work.<br>
<br>
(Honestly, I am very pessimistic about this, because of my experience in GRUB<br>
Legacy. In this case, many people only complained continuously for years,<br>
although they could do themselves. So I had to write the manual myself,<br>
merely because I was too tired to see those people any more.)<br>
<br>
Regards,<br>
Okuji<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br>

------=_Part_139839_5392447.1227472989493--


