Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I07MO-0004IB-JO
	for mharc-grub-devel@gnu.org; Sun, 17 Jun 2007 22:52:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I07MM-0004I6-S2
	for grub-devel@gnu.org; Sun, 17 Jun 2007 22:52:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I07ML-0004Hu-AW
	for grub-devel@gnu.org; Sun, 17 Jun 2007 22:52:53 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I07ML-0004Hr-51
	for grub-devel@gnu.org; Sun, 17 Jun 2007 22:52:53 -0400
Received: from ug-out-1314.google.com ([66.249.92.173])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ashok.grubdev@gmail.com>) id 1I07MK-0008E8-DB
	for grub-devel@gnu.org; Sun, 17 Jun 2007 22:52:52 -0400
Received: by ug-out-1314.google.com with SMTP id 34so571539ugf
	for <grub-devel@gnu.org>; Sun, 17 Jun 2007 19:52:51 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=iQu8jJnvIyaXcxkxcqxoeTI6iNgp5Jv2BTDLkRQ1CbLl8Q2Hrp71LdxSmjM7ThxMglLJHVcLXhSNg0P9g0YFj0H9vohu/jdyRep0eD1YFa8PAsVNTmZOhgPQriDgvvmzHqSVrGNr6CHtPgMsSzftlxkM8ZoEehH0aZkfuHGPdAI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=ZoMgvTLyhaVrvnd/dydcrjGb1FVaRybfY12hpDdiBew9leQhAe2m7Vr2BTCe+VQVZ0WZEebr1wOCUlYPB4OUqzDuSEF3Sk9yK2ad8UYmfpkoalR4mNpwnXJXT5wnMg7XBSmzxzPapXblTR3zzcsyS4lVU/FN6XRE05wwqKUQkV0=
Received: by 10.67.32.6 with SMTP id k6mr4691758ugj.1182135171090;
	Sun, 17 Jun 2007 19:52:51 -0700 (PDT)
Received: by 10.67.103.18 with HTTP; Sun, 17 Jun 2007 19:52:51 -0700 (PDT)
Message-ID: <5efccdf20706171952t4b7db75buaff91e290605709@mail.gmail.com>
Date: Sun, 17 Jun 2007 22:52:51 -0400
From: "Ashok kumar" <ashok.grubdev@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <46752D5B.1000001@nic.fi>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_41566_10958126.1182135171052"
References: <46752D5B.1000001@nic.fi>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: status update for grub 2 developments?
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
X-List-Received-Date: Mon, 18 Jun 2007 02:52:55 -0000

------=_Part_41566_10958126.1182135171052
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On 6/17/07, Vesa J=E4=E4skel=E4inen <chaac@nic.fi> wrote:
>
> Hi all!
>
> I think it would be wise to keep some kind of status updates from time
> to time so we can keep track on what people are doing (related to grub
> 2). If we continue with current situation we are long in 2010's before
> we have next release.
>
> I think it would also be important to coordinate more different
> activities within grub 2. In example graphical menu has been issue for
> several years now :). Therefore I would propose that we would setup a
> group of people that would concentrate on specific issues related to
> implmentation (like a work group or something). I do not see it as a
> requirement that this group of people would implement the feature
> (though that would be good), but most importantly to draft out how
> features should work. When there is a spec written how feature should
> work then it would be much easier to implement that feature and then it
> would match ideology of other relevant developers (eg. to get patch
> accepted).
>
> I would see that at least following working groups should be formed. Of
> course we could tackle design issue at a time and then move to other
> issues.
>
> - Graphical menu (needs API spec, configuration file specs, guidelines
> for implementation, information how to integrate with scripting)
>
> - Network support (needs API spec, driver architecture, protocol stacks,
> file system support)



I am interested on Network Support.
i am interested on Real tek 8139 driver, which is available in grub legacy
itself.
i am tring to port it for GRUB2.

after completing that, i am interested to invlove on bootp,ifconfig command
development

i am looking for ideas from Network support team members ..


Ashok




Perhaps some others too... (please add)
>
> Anyway. First of all I would like to hear if you are developing
> something above or something else, reply this e-mail and tell us about
> it, there is no reason that work should be duplicated. Especially if you
> are already developing a feature your words would be good to be heard.
> If you are just reporting back list of stuff you are working on, please
> keep list as simple and clean as we want only big picture :). You could
> also describe how are you progressing with the feature.
>
> Ideas are welcome where to store this information are also welcome :).
> We would need to track requirements for features on component level.
> More automated the better.
>
> Thanks
> Vesa J=E4=E4skel=E4inen
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

------=_Part_41566_10958126.1182135171052
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

<br><br><div><span class=3D"gmail_quote">On 6/17/07, <b class=3D"gmail_send=
ername">Vesa J=E4=E4skel=E4inen</b> &lt;<a href=3D"mailto:chaac@nic.fi">cha=
ac@nic.fi</a>&gt; wrote:</span><blockquote class=3D"gmail_quote" style=3D"b=
order-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; paddin=
g-left: 1ex;">
Hi all!<br><br>I think it would be wise to keep some kind of status updates=
 from time<br>to time so we can keep track on what people are doing (relate=
d to grub<br>2). If we continue with current situation we are long in 2010&=
#39;s before
<br>we have next release.<br><br>I think it would also be important to coor=
dinate more different<br>activities within grub 2. In example graphical men=
u has been issue for<br>several years now :). Therefore I would propose tha=
t we would setup a
<br>group of people that would concentrate on specific issues related to<br=
>implmentation (like a work group or something). I do not see it as a<br>re=
quirement that this group of people would implement the feature<br>(though =
that would be good), but most importantly to draft out how
<br>features should work. When there is a spec written how feature should<b=
r>work then it would be much easier to implement that feature and then it<b=
r>would match ideology of other relevant developers (eg. to get patch<br>
accepted).<br><br>I would see that at least following working groups should=
 be formed. Of<br>course we could tackle design issue at a time and then mo=
ve to other issues.<br><br>- Graphical menu (needs API spec, configuration =
file specs, guidelines
<br>for implementation, information how to integrate with scripting)<br><br=
>- Network support (needs API spec, driver architecture, protocol stacks,<b=
r>file system support)</blockquote><div><br><br>I am interested on Network =
Support.=20
<br>i am interested on Real tek 8139 driver, which is available in grub leg=
acy itself.<br>i am tring to port it for GRUB2.<br><br>after completing tha=
t, i am interested to invlove on bootp,ifconfig command development<br>
<br>i am looking for ideas from Network support team members .. <br><br><br=
>Ashok<br><br><br>&nbsp;</div><br><blockquote class=3D"gmail_quote" style=
=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; p=
adding-left: 1ex;">
Perhaps some others too... (please add)<br><br>Anyway. First of all I would=
 like to hear if you are developing<br>something above or something else, r=
eply this e-mail and tell us about<br>it, there is no reason that work shou=
ld be duplicated. Especially if you
<br>are already developing a feature your words would be good to be heard.<=
br>If you are just reporting back list of stuff you are working on, please<=
br>keep list as simple and clean as we want only big picture :). You could
<br>also describe how are you progressing with the feature.<br><br>Ideas ar=
e welcome where to store this information are also welcome :).<br>We would =
need to track requirements for features on component level.<br>More automat=
ed the better.
<br><br>Thanks<br>Vesa J=E4=E4skel=E4inen<br><br><br>______________________=
_________________________<br>Grub-devel mailing list<br><a href=3D"mailto:G=
rub-devel@gnu.org">Grub-devel@gnu.org</a><br><a href=3D"http://lists.gnu.or=
g/mailman/listinfo/grub-devel">
http://lists.gnu.org/mailman/listinfo/grub-devel</a><br></blockquote></div>=
<br>

------=_Part_41566_10958126.1182135171052--


