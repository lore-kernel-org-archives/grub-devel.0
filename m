Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ip8op-0006Ux-UL
	for mharc-grub-devel@gnu.org; Mon, 05 Nov 2007 15:45:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ip8oo-0006Ti-G8
	for grub-devel@gnu.org; Mon, 05 Nov 2007 15:45:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ip8on-0006Su-0t
	for grub-devel@gnu.org; Mon, 05 Nov 2007 15:45:09 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ip8om-0006Sq-Pl
	for grub-devel@gnu.org; Mon, 05 Nov 2007 15:45:08 -0500
Received: from an-out-0708.google.com ([209.85.132.245])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chris.john.wal@gmail.com>) id 1Ip8om-0000q7-Eq
	for grub-devel@gnu.org; Mon, 05 Nov 2007 15:45:08 -0500
Received: by an-out-0708.google.com with SMTP id c38so207472ana
	for <grub-devel@gnu.org>; Mon, 05 Nov 2007 12:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	bh=0f+E+Aiu0R9BpbRr2B24o0eGtdSGJO7Yhpp4o6P6jE4=;
	b=Oy5sWLFrlCFgLWx/vnKLDutkwQbbu6Ut9Si8qOtgGA4UcV0hkv9isWno++6Ik6B2SY/LzmkA7SYSvCwVARWbeL5AAaM361c66708FFDlE6aIUX7StkMEtjqa3SLqnInHVH6RaktmyU+dEraC81Fa8GV2ckfVK4RiPREWlH5IaZ0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=MRziGxmH7vfj4o6FK/Zy53tg88zyZTc6uG03FurtC4BD2O6fbmDsveZZLAmJb0nGu//ByYsEp3+zrbc1So8Hj6JzhMC3zbDm1HJcRCexn+qBADKnAEeJMTZqblRBD0RWK6NmYxW4q5H1RpSHFZNRF/QtGVTo53JOah395rHcSxk=
Received: by 10.101.68.19 with SMTP id v19mr7034870ank.1194295507596;
	Mon, 05 Nov 2007 12:45:07 -0800 (PST)
Received: by 10.100.240.13 with HTTP; Mon, 5 Nov 2007 12:45:07 -0800 (PST)
Message-ID: <33b7db670711051245p6221a0b2x344d19b47c411ca1@mail.gmail.com>
Date: Mon, 5 Nov 2007 15:45:07 -0500
From: "Christopher Walker" <chris.john.wal@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20071105153532.GD5390@thorin>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_6732_12361592.1194295507589"
References: <13554502.post@talk.nabble.com> <20071105153532.GD5390@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: How do I boot a standalone program in grub (a password checker
	via serial input) before allowing grub to continue booting?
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
X-List-Received-Date: Mon, 05 Nov 2007 20:45:11 -0000

------=_Part_6732_12361592.1194295507589
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

I know someone was working on this.  I need to create my own program for
personal use.

On 11/5/07, Robert Millan <rmh@aybabtu.com> wrote:
>
> On Sat, Nov 03, 2007 at 09:58:37AM -0700, CurlyCoconutTree wrote:
> >
> > How do I boot a standalone program in grub (1.95) (a password checker
> via
> > serial input) before allowing grub to continue booting?  I'm trying to
> > develop a program that will run, stand alone or with the libraries Grub
> > gives me access to, parse serial data for a password, store the password
> to
> > the MBR, then if valid return to Grub to boot windows... I'm not looking
> for
> > a solution, I'm just looking for a place to start!  Grub, is pretty
> poorly
> > documented and I wouldn't be posting this is there was more (or I could
> find
> > more) info on how to develop for GRUB.  I guess I'd be a 'noob'... I
> hate
> > using that term... we all have to start from some where.
>
> IIRC someone implemented password checks in boot already, or was working
> on
> that, but hasn't been merged yet.  I suggest you check the mailing list
> archives.
>
> --
> Robert Millan
>
> <GPLv2> I know my rights; I want my phone call!
> <DRM> What use is a phone call, if you are unable to speak?
> (as seen on /.)
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

------=_Part_6732_12361592.1194295507589
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

I know someone was working on this.&nbsp; I need to create my own program for personal use.<br><br><div><span class="gmail_quote">On 11/5/07, <b class="gmail_sendername">Robert Millan</b> &lt;<a href="mailto:rmh@aybabtu.com">rmh@aybabtu.com
</a>&gt; wrote:</span><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">On Sat, Nov 03, 2007 at 09:58:37AM -0700, CurlyCoconutTree wrote:<br>&gt;
<br>&gt; How do I boot a standalone program in grub (1.95) (a password checker via<br>&gt; serial input) before allowing grub to continue booting?&nbsp;&nbsp;I&#39;m trying to<br>&gt; develop a program that will run, stand alone or with the libraries Grub
<br>&gt; gives me access to, parse serial data for a password, store the password to<br>&gt; the MBR, then if valid return to Grub to boot windows... I&#39;m not looking for<br>&gt; a solution, I&#39;m just looking for a place to start!&nbsp;&nbsp;Grub, is pretty poorly
<br>&gt; documented and I wouldn&#39;t be posting this is there was more (or I could find<br>&gt; more) info on how to develop for GRUB.&nbsp;&nbsp;I guess I&#39;d be a &#39;noob&#39;... I hate<br>&gt; using that term... we all have to start from some where.
<br><br>IIRC someone implemented password checks in boot already, or was working on<br>that, but hasn&#39;t been merged yet.&nbsp;&nbsp;I suggest you check the mailing list<br>archives.<br><br>--<br>Robert Millan<br><br>&lt;GPLv2&gt; I know my rights; I want my phone call!
<br>&lt;DRM&gt; What use is a phone call, if you are unable to speak?<br>(as seen on /.)<br><br><br>_______________________________________________<br>Grub-devel mailing list<br><a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org
</a><br><a href="http://lists.gnu.org/mailman/listinfo/grub-devel">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br></blockquote></div><br>

------=_Part_6732_12361592.1194295507589--


