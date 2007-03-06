Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HOdub-0007Ez-NH
	for mharc-grub-devel@gnu.org; Tue, 06 Mar 2007 12:57:21 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HOduZ-0007ET-7A
	for grub-devel@gnu.org; Tue, 06 Mar 2007 12:57:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HOduY-0007E1-CH
	for grub-devel@gnu.org; Tue, 06 Mar 2007 12:57:18 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HOduY-0007Dy-7F
	for grub-devel@gnu.org; Tue, 06 Mar 2007 12:57:18 -0500
Received: from hu-out-0506.google.com ([72.14.214.229])
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1HOduV-0003xB-Qz
	for grub-devel@gnu.org; Tue, 06 Mar 2007 12:57:17 -0500
Received: by hu-out-0506.google.com with SMTP id 19so1721967hue
	for <grub-devel@gnu.org>; Tue, 06 Mar 2007 09:56:59 -0800 (PST)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=cPxMJ3o7XV3Q/8/2a6TA6o8wqFesT2SAsB8tCIEzsnacsT5RA0l2a4BohmSjU5zeUevMM571vSrmdtV/wZkWLANkyEjwtceVe3WycG+5q7FdVYPPBfACAy5/aFOEtZYV8ZhTGXFRZxxsn6g/umt7XIvNwm8Nv83JO+nky9PAZYk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=YOHSZhRt1WpNKCD+e3GBM0YWIxG8ViFR9i+8sfOm82bKJJ9Ai7zALFxTILnGcOXU8zj3Lz1Vgq0hN+Bu1BzFcTNzqV6eZaqbdupJ+ktpU5XaRsytk1pIcQbXpHEO5Ri+iMfpdQu2777tmcEBdvKGqCafjHQ89Nq9fPkaIbPlXKw=
Received: by 10.70.109.12 with SMTP id h12mr207922wxc.1173203818163;
	Tue, 06 Mar 2007 09:56:58 -0800 (PST)
Received: by 10.70.126.2 with HTTP; Tue, 6 Mar 2007 09:56:58 -0800 (PST)
Message-ID: <6e7f10b90703060956v28e6cfc5g666d4fe83240df5b@mail.gmail.com>
Date: Tue, 6 Mar 2007 18:56:58 +0100
From: "Er Zapito" <erzapito@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20070306170716.GI4439@fencepost.gnu.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_41096_27882392.1173203818064"
References: <200703051817.19982.okuji@enbug.org>
	<87wt1ur6re.fsf@night.trouble.net>
	<20070306170716.GI4439@fencepost.gnu.org>
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: Google Summer of Code 2007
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
X-List-Received-Date: Tue, 06 Mar 2007 17:57:19 -0000

------=_Part_41096_27882392.1173203818064
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Well, I'm still interested in developing a "fancy" menu interface. Anyway, I
had to develop a net module for the GRUB2, and I was working on write
support for the ext2 file system when the proyect was cancelled :/.

On 3/6/07, Thomas Schwinge <tschwinge@gnu.org> wrote:
>
> Hello!
>
> On Tue, Mar 06, 2007 at 11:44:21AM +0100, Johan Rydberg wrote:
> > "Yoshinori K. Okuji" <okuji@enbug.org> writes:
> > > As you may know, Google Summer of Code 2007 is about starting:
> >
> > Are we suggesting any tasks that could be done by the student(s)?
>
> That's how it is supposed to work, yes.  The mentoring organization (GNU)
> will publish a list of tasks it has mentors for.  From that list the
> students then can select.  This list of tasks is made up from the input
> that the individual GNU (sub)projects provide.  And their maintainers, in
> turn, can get ideas for tasks either from having them already in their
> minds or from students that say: ``Hey, if you put up such a task, then
> I'm going to apply for it.''
>
> So, if you have ideas for tasks and could imagine mentoring them, then
> speak up.
>
>
> Regards,
> Thomas
>
> -----BEGIN PGP SIGNATURE-----
> Version: GnuPG v1.4.2.2 (GNU/Linux)
>
> iD8DBQFF7Z/Egfzh735dTTURAmk+AJ9ZjR6ZX197TBBLyS2V6vRxp5yg8ACfWXUa
> d2jA65q9L7m5s8+A3Ydt1NM=
> =4/HF
> -----END PGP SIGNATURE-----
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


-- 
---
erzapito@gmail.com   @  google talk :D
---

------=_Part_41096_27882392.1173203818064
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Well, I&#39;m still interested in developing a &quot;fancy&quot; menu interface. Anyway, I had to develop a net module for the GRUB2, and I was working on write support for the ext2 file system when the proyect was cancelled :/. 
<br><br><div><span class="gmail_quote">On 3/6/07, <b class="gmail_sendername">Thomas Schwinge</b> &lt;<a href="mailto:tschwinge@gnu.org">tschwinge@gnu.org</a>&gt; wrote:</span><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Hello!<br><br>On Tue, Mar 06, 2007 at 11:44:21AM +0100, Johan Rydberg wrote:<br>&gt; &quot;Yoshinori K. Okuji&quot; &lt;<a href="mailto:okuji@enbug.org">okuji@enbug.org</a>&gt; writes:<br>&gt; &gt; As you may know, Google Summer of Code 2007 is about starting:
<br>&gt;<br>&gt; Are we suggesting any tasks that could be done by the student(s)?<br><br>That&#39;s how it is supposed to work, yes.&nbsp;&nbsp;The mentoring organization (GNU)<br>will publish a list of tasks it has mentors for.&nbsp;&nbsp;From that list the
<br>students then can select.&nbsp;&nbsp;This list of tasks is made up from the input<br>that the individual GNU (sub)projects provide.&nbsp;&nbsp;And their maintainers, in<br>turn, can get ideas for tasks either from having them already in their
<br>minds or from students that say: ``Hey, if you put up such a task, then<br>I&#39;m going to apply for it.&#39;&#39;<br><br>So, if you have ideas for tasks and could imagine mentoring them, then<br>speak up.<br><br><br>
Regards,<br> Thomas<br><br>-----BEGIN PGP SIGNATURE-----<br>Version: GnuPG v1.4.2.2 (GNU/Linux)<br><br>iD8DBQFF7Z/Egfzh735dTTURAmk+AJ9ZjR6ZX197TBBLyS2V6vRxp5yg8ACfWXUa<br>d2jA65q9L7m5s8+A3Ydt1NM=<br>=4/HF<br>-----END PGP SIGNATURE-----
<br><br>_______________________________________________<br>Grub-devel mailing list<br><a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br><a href="http://lists.gnu.org/mailman/listinfo/grub-devel">http://lists.gnu.org/mailman/listinfo/grub-devel
</a><br><br></blockquote></div><br><br clear="all"><br>-- <br>---<br><a href="mailto:erzapito@gmail.com">erzapito@gmail.com</a>&nbsp;&nbsp; @&nbsp;&nbsp;google talk :D<br>---

------=_Part_41096_27882392.1173203818064--


