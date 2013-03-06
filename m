Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UDKWT-0001rP-8b
	for mharc-grub-devel@gnu.org; Wed, 06 Mar 2013 15:01:09 -0500
Received: from eggs.gnu.org ([208.118.235.92]:53627)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <djringjr@gmail.com>) id 1UDKWN-0001qR-GC
	for grub-devel@gnu.org; Wed, 06 Mar 2013 15:01:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <djringjr@gmail.com>) id 1UDKWI-0001pE-7X
	for grub-devel@gnu.org; Wed, 06 Mar 2013 15:01:03 -0500
Received: from mail-ob0-x22e.google.com ([2607:f8b0:4003:c01::22e]:54670)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <djringjr@gmail.com>) id 1UDKWH-0001ol-Vx
	for grub-devel@gnu.org; Wed, 06 Mar 2013 15:00:58 -0500
Received: by mail-ob0-f174.google.com with SMTP id 16so3864330obc.33
	for <grub-devel@gnu.org>; Wed, 06 Mar 2013 12:00:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type;
	bh=Zp2psbvipleLR4WfS4MpvmRpwgDVcFB74O6TKCTi4hk=;
	b=XaU/2j4hb4xRX9VJ3Df3Qyfe43bg23+j+lHRs0bEkI2VpTcgdDkrY3arcgR5ZTqxG4
	ODUaz7Rs4SDrPevD3GUWfM8U6f5rvmRGj/0h1t6CVzVmacpKdvWGhwVw7JKRG/FwahKn
	9vnzKjgUUTqzJOeXSZXxFCrvCO6S2vbnXALxDszlM9BMUkAUA86QE9rMR+DRoPhXhfuc
	9WV5dAOBpTf6K1yzKnmCzVDMREX2xWMtoDTFkfx5bXvWftXH2yq2Lc88G39BPrzJc83n
	hew4M5BXG0trPpDSc9/sQq+xyyxNnfMZOFEYzA0kGuDFid50NbH0E2WfZmR/1d2k8JiW
	25Lw==
X-Received: by 10.182.98.44 with SMTP id ef12mr24016893obb.25.1362600056694;
	Wed, 06 Mar 2013 12:00:56 -0800 (PST)
MIME-Version: 1.0
Sender: djringjr@gmail.com
Received: by 10.76.87.5 with HTTP; Wed, 6 Mar 2013 12:00:16 -0800 (PST)
In-Reply-To: <CAHh2SOSEXdxi2XEvYce_5iiQ=ggqp5FMKeX_NE70Tq5G3Das2A@mail.gmail.com>
References: <BLU002-W38C02C7D622E3B031DD59CFDF80@phx.gbl>
	<CADO5Rbi-zbcqSPzJG=hThG+vZWtp4mA_6QZzZe8DtmJ=_SUeSg@mail.gmail.com>
	<4ECA22CA-4356-4352-81DC-DDD59B8FA635@colorremedies.com>
	<CADO5RbhY=vx_H5WSsb61yCohwDGnDPzoaCE7dYitn4eMWL9L_Q@mail.gmail.com>
	<CAHh2SOSEXdxi2XEvYce_5iiQ=ggqp5FMKeX_NE70Tq5G3Das2A@mail.gmail.com>
From: "D.J.J. Ring, Jr." <n1ea@arrl.net>
Date: Wed, 6 Mar 2013 15:00:16 -0500
X-Google-Sender-Auth: 2MsOOQXNmNB-N_Ud5jYyNbd_hlA
Message-ID: <CADO5Rbj0FMpsWG0tiBL6KK56dJ0WbY5r21GkTb9EH8=0ouA+Uw@mail.gmail.com>
Subject: Re: Console Resolution with GRUB2
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=14dae93b59b659b23704d7470c67
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::22e
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 06 Mar 2013 20:01:08 -0000

--14dae93b59b659b23704d7470c67
Content-Type: multipart/alternative; boundary=14dae93b59b659b23404d7470c65

--14dae93b59b659b23404d7470c65
Content-Type: text/plain; charset=UTF-8

Hello Jordan,

Thanks for your kind help.

Unfortunately I was in terrible pain due to illness and I'm blaming it for
overlooking a dependency or step I needed to follow when installing
grub-legacy.

It failed and I can no longer boot  my computer.  Since the program doesn't
seem to have set up correctly SuperGrub and the other Grub fixing CDs won't
work.  Also since I have no native driver for either eth0 or wifi on the
computer, I cannot just reinstall the system.  I need to but the hard drive
on another computer and install the kernel modules then pop it in my
computer, but this takes time and another computer. I hope I can borrow my
friend's computer where I write this.

I saved grub and grub-install --version from GRUB2 on my gmail account in
case I had problems putting Grub Legacy back on this computer.

I should have tried Andrey Borzenkov's suggeston about vga= line now
working.  Has it worked for the start, we would not have had such trouble.
 The command line community has been hacking up keep gfxpayload and other
parameters.   Hopefully the developers of GRUB will put in a line # To Keep
GRUB console resolution in virtual consoles uncomment the next line by
removing #.  Would solve the problem for us.

More later.

Thanks again to all.

David J. Ring, Jr., N1EA <http://www.qsl.net/n1ea/>  Radio-Officers
Group<http://groups.google.com/group/radio-officers?hl=en>-- Join
CW email list <http://mailman.qth.net/mailman/listinfo/cw%20> -- Historic
Morse Recordings <http://tiny.cc/n1ea>
*Gopher Hole:*  gopher://sdf.org/1/users/djringjr/ (native or with
Firefox's Overbite extension) or via http to gopher
gateway<http://gopher.floodgap.com/gopher/gw?gopher://sdf.org/1/users/djringjr/>
*C**hat* Skype: djringjr MSN: djringjr@msn.com AIM: N1EA icq: 27380609

=30=


On Sat, Mar 2, 2013 at 3:14 AM, Jordan Uggla <jordan.uggla@gmail.com> wrote:

> On Fri, Mar 1, 2013 at 10:56 PM, D.J.J. Ring, Jr. <n1ea@arrl.net> wrote:
> > Chris,
> >
> > That doesn't explain why if I go back to grub-legacy everything works.  I
>
> My guess is that you simply didn't have the same mode configured in
> grub legacy as you do in grub2. If you don't think that's the case
> then please give us some data to work with to determine what the
> difference actually is.
>
> Assuming that you're currently using grub2, and that you want a
> console and grub menu resolution of 1024x768 please do the following,
> in the order given:
>
> 1: Ensure that GRUB_GFXMODE in /etc/default/grub is set to "1024x768",
> that GRUB_GFXPAYLOAD is either not set, set to "keep" or also set to
> "1024x768"
>
> 2: Run "grub-mkconfig -o /boot/grub/grub.cfg" to ensure that these
> settings have been applied to the grub.cfg in use.
>
> 3: Save the full contents of both /etc/default/grub and
> /boot/grub/grub.cfg so that you can include them in your reply email.
>
> 4: Save the output of "grub-install --version".
>
> 5: Reboot and confirm that your console resolution is not 1024x768.
>
> 6: Install grub legacy.
>
> 7: Configure grub legacy to hand off a mode of 1024x768.
>
> 8: Save the full contents of your /boot/grub/menu.lst .
>
> 9: Save the output of "grub-install --version" again.
>
> 10: Reboot and confirm that your console resolution *is* 1024x768.
>
> Then reply with the two saved outputs of "grub-install --version" and
> the full contents of /etc/default/grub, /boot/grub/grub.cfg, and
> /boot/grub/menu.lst .
>
> Please do not reply with any other unrelated discussion for now, I
> would like to stick to one thing at a time to prevent this thread from
> getting more chaotic.
>
> --
> Jordan Uggla (Jordan_U on irc.freenode.net)
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--14dae93b59b659b23404d7470c65
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello Jordan,<div><br></div><div>Thanks for your kind help.</div><div><br><=
/div><div>Unfortunately I was in terrible pain due to illness and I&#39;m b=
laming it for overlooking a dependency or step I needed to follow when inst=
alling grub-legacy.</div>

<div><br></div><div>It failed and I can no longer boot =C2=A0my computer. =
=C2=A0Since the program doesn&#39;t seem to have set up correctly SuperGrub=
 and the other Grub fixing CDs won&#39;t work. =C2=A0Also since I have no n=
ative driver for either eth0 or wifi on the computer, I cannot just reinsta=
ll the system. =C2=A0I need to but the hard drive on another computer and i=
nstall the kernel modules then pop it in my computer, but this takes time a=
nd another computer. I hope I can borrow my friend&#39;s computer where I w=
rite this.</div>

<div><br></div><div>I saved grub and grub-install --version from GRUB2 on m=
y gmail account in case I had problems putting Grub Legacy back on this com=
puter.</div><div><br></div><div>I should have tried Andrey Borzenkov&#39;s =
suggeston about vga=3D line now working. =C2=A0Has it worked for the start,=
 we would not have had such trouble. =C2=A0The command line community has b=
een hacking up keep gfxpayload and other parameters. =C2=A0 Hopefully the d=
evelopers of GRUB will put in a line # To Keep GRUB console resolution in v=
irtual consoles uncomment the next line by removing #. =C2=A0Would solve th=
e problem for us.</div>

<div><br></div><div>More later.</div><div><br></div><div>Thanks again to al=
l.</div><div><br></div><div><div><div>


<div dir=3D"ltr" style=3D"font-size:13.3px;font-family:arial,sans-serif;pad=
ding:10px 0pt 5px">David J. Ring, Jr., <span><a href=3D"http://www.qsl.net/=
n1ea/" target=3D"_blank">N1EA</a>=C2=A0=C2=A0</span><a href=3D"http://group=
s.google.com/group/radio-officers?hl=3Den" style target=3D"_blank">Radio-Of=
ficers Group</a> -- <a href=3D"http://mailman.qth.net/mailman/listinfo/cw%2=
0" target=3D"_blank">Join CW email list</a> --=C2=A0<a href=3D"http://tiny.=
cc/n1ea" target=3D"_blank">Historic Morse Recordings</a><font face=3D"arial=
, sans-serif">=C2=A0</font></div>


<div dir=3D"ltr" style=3D"font-size:13.3px;font-family:arial,sans-serif;pad=
ding:10px 0pt 5px"><font style=3D"font-size:13.3px" face=3D"arial, sans-ser=
if"><b>Gopher Hole:</b> =C2=A0gopher://</font><a href=3D"gopher://sdf.org/1=
/users/djringjr/" style=3D"font-size:13.3px" target=3D"_blank">sdf.org/1/us=
ers/djringjr/</a><font style=3D"font-size:13.3px" face=3D"arial, sans-serif=
">=C2=A0(native or with Firefox&#39;s Overbite=C2=A0</font><font style=3D"f=
ont-size:13.3px" face=3D"arial, sans-serif">extension</font><font style=3D"=
font-size:13.3px" face=3D"arial, sans-serif">) </font><span style=3D"font-s=
ize:13.3px">or via <a href=3D"http://gopher.floodgap.com/gopher/gw?gopher:/=
/sdf.org/1/users/djringjr/" target=3D"_blank">http to gopher gateway</a></s=
pan></div>


<div style><span style=3D"font-family:arial,sans-serif;font-size:13.3px"><b=
>C</b></span><span style=3D"font-family:arial,sans-serif;font-size:13.3px">=
<b>hat</b>  </span><font><img src=3D"http://www.images.wisestamp.com/skype.=
png" alt=3D"" style=3D"font-family:arial,sans-serif;font-size:13.3px;vertic=
al-align:middle;padding-right:5px" height=3D"16" width=3D"16"></font><font =
style=3D"font-family:arial,sans-serif;font-weight:bold;font-size:9pt">Skype=
</font><font style=3D"color:gray;font-family:arial,sans-serif;font-weight:b=
old;font-size:9pt">: </font><font style=3D"font-family:arial,sans-serif;fon=
t-size:13.3px;vertical-align:middle">djringjr</font><span style=3D"font-fam=
ily:arial,sans-serif;font-size:13.3px">  </span><font><img src=3D"http://ww=
w.images.wisestamp.com/msn.png" alt=3D"" style=3D"font-family:arial,sans-se=
rif;font-size:13.3px;vertical-align:middle;padding-right:5px" height=3D"16"=
 width=3D"16"></font><font style=3D"font-family:arial,sans-serif;font-weigh=
t:bold;font-size:9pt"><span style>MSN</span><font color=3D"#808080">: </fon=
t></font><font style=3D"font-family:arial,sans-serif;font-size:13.3px;verti=
cal-align:middle"><a href=3D"mailto:djringjr@msn.com" target=3D"_blank">djr=
ingjr@msn.com</a></font><span style=3D"font-family:arial,sans-serif;font-si=
ze:13.3px">  </span><font><img src=3D"http://www.images.wisestamp.com/aim.p=
ng" alt=3D"" style=3D"font-family:arial,sans-serif;font-size:13.3px;vertica=
l-align:middle;padding-right:5px" height=3D"16" width=3D"16"></font><font s=
tyle=3D"font-family:arial,sans-serif;font-weight:bold;font-size:9pt"><span =
style>AIM</span><font color=3D"#808080">: </font></font><font style=3D"font=
-family:arial,sans-serif;font-size:13.3px;vertical-align:middle">N1EA</font=
><span style=3D"font-family:arial,sans-serif;font-size:13.3px">  </span><fo=
nt><img src=3D"http://www.images.wisestamp.com/icq.png" alt=3D"" style=3D"f=
ont-family:arial,sans-serif;font-size:13.3px;vertical-align:middle;padding-=
right:5px" height=3D"16" width=3D"16"></font><font style=3D"font-family:ari=
al,sans-serif;font-weight:bold;font-size:9pt">icq</font><font style=3D"colo=
r:gray;font-family:arial,sans-serif;font-weight:bold;font-size:9pt">: </fon=
t><font style=3D"font-family:arial,sans-serif;font-size:13.3px;vertical-ali=
gn:middle">27380609<br>


<br></font></div></div><div style=3D"font-size:13.3px;padding-bottom:5px"><=
span style=3D"font-size:13.3px">=3D30=3D</span></div></div>
<br><br><div class=3D"gmail_quote">On Sat, Mar 2, 2013 at 3:14 AM, Jordan U=
ggla <span dir=3D"ltr">&lt;<a href=3D"mailto:jordan.uggla@gmail.com" target=
=3D"_blank">jordan.uggla@gmail.com</a>&gt;</span> wrote:<br><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex">


<div>On Fri, Mar 1, 2013 at 10:56 PM, D.J.J. Ring, Jr. &lt;<a href=3D"mailt=
o:n1ea@arrl.net" target=3D"_blank">n1ea@arrl.net</a>&gt; wrote:<br>
&gt; Chris,<br>
&gt;<br>
&gt; That doesn&#39;t explain why if I go back to grub-legacy everything wo=
rks. =C2=A0I<br>
<br>
</div>My guess is that you simply didn&#39;t have the same mode configured =
in<br>
grub legacy as you do in grub2. If you don&#39;t think that&#39;s the case<=
br>
then please give us some data to work with to determine what the<br>
difference actually is.<br>
<br>
Assuming that you&#39;re currently using grub2, and that you want a<br>
console and grub menu resolution of 1024x768 please do the following,<br>
in the order given:<br>
<br>
1: Ensure that GRUB_GFXMODE in /etc/default/grub is set to &quot;1024x768&q=
uot;,<br>
that GRUB_GFXPAYLOAD is either not set, set to &quot;keep&quot; or also set=
 to<br>
&quot;1024x768&quot;<br>
<br>
2: Run &quot;grub-mkconfig -o /boot/grub/grub.cfg&quot; to ensure that thes=
e<br>
settings have been applied to the grub.cfg in use.<br>
<br>
3: Save the full contents of both /etc/default/grub and<br>
/boot/grub/grub.cfg so that you can include them in your reply email.<br>
<br>
4: Save the output of &quot;grub-install --version&quot;.<br>
<br>
5: Reboot and confirm that your console resolution is not 1024x768.<br>
<br>
6: Install grub legacy.<br>
<br>
7: Configure grub legacy to hand off a mode of 1024x768.<br>
<br>
8: Save the full contents of your /boot/grub/menu.lst .<br>
<br>
9: Save the output of &quot;grub-install --version&quot; again.<br>
<br>
10: Reboot and confirm that your console resolution *is* 1024x768.<br>
<br>
Then reply with the two saved outputs of &quot;grub-install --version&quot;=
 and<br>
the full contents of /etc/default/grub, /boot/grub/grub.cfg, and<br>
/boot/grub/menu.lst .<br>
<br>
Please do not reply with any other unrelated discussion for now, I<br>
would like to stick to one thing at a time to prevent this thread from<br>
getting more chaotic.<br>
<div><br>
--<br>
Jordan Uggla (Jordan_U on <a href=3D"http://irc.freenode.net" target=3D"_bl=
ank">irc.freenode.net</a>)<br>
<br>
</div><div><div>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br>
</div>

--14dae93b59b659b23404d7470c65--
--14dae93b59b659b23704d7470c67
Content-Type: application/octet-stream; name=grub
Content-Disposition: attachment; filename=grub
Content-Transfer-Encoding: base64
X-Attachment-Id: f_hduo14jt0

R1JVQl9ERUZBVUxUPTAKR1JVQl9USU1FT1VUPTUKR1JVQl9ESVNUUklCVVRPUj0iQXJjaCIKR1JV
Ql9DTURMSU5FX0xJTlVYX0RFRkFVTFQ9InF1aWV0IgpHUlVCX0NNRExJTkVfTElOVVg9IiIKCiMg
UHJlbG9hZCBib3RoIEdQVCBhbmQgTUJSIG1vZHVsZXMgc28gdGhhdCB0aGV5IGFyZSBub3QgbWlz
c2VkCkdSVUJfUFJFTE9BRF9NT0RVTEVTPSJwYXJ0X2dwdCBwYXJ0X21zZG9zIgoKIyBVbmNvbW1l
bnQgdG8gZW5hYmxlIEhpZGRlbiBNZW51LCBhbmQgb3B0aW9uYWxseSBoaWRlIHRoZSB0aW1lb3V0
IGNvdW50CiNHUlVCX0hJRERFTl9USU1FT1VUPTUKI0dSVUJfSElEREVOX1RJTUVPVVRfUVVJRVQ9
dHJ1ZQoKIyBVbmNvbW1lbnQgdG8gdXNlIGJhc2ljIGNvbnNvbGUKR1JVQl9URVJNSU5BTF9JTlBV
VD1jb25zb2xlCgojIFVuY29tbWVudCB0byBkaXNhYmxlIGdyYXBoaWNhbCB0ZXJtaW5hbAojR1JV
Ql9URVJNSU5BTF9PVVRQVVQ9Y29uc29sZQoKIyBUaGUgcmVzb2x1dGlvbiB1c2VkIG9uIGdyYXBo
aWNhbCB0ZXJtaW5hbAojIG5vdGUgdGhhdCB5b3UgY2FuIHVzZSBvbmx5IG1vZGVzIHdoaWNoIHlv
dXIgZ3JhcGhpYyBjYXJkIHN1cHBvcnRzIHZpYSBWQkUKIyB5b3UgY2FuIHNlZSB0aGVtIGluIHJl
YWwgR1JVQiB3aXRoIHRoZSBjb21tYW5kIGB2YmVpbmZvJwpHUlVCX0dGWE1PREU9NjQweDQ4MAoK
IyBVbmNvbW1lbnQgdG8gYWxsb3cgdGhlIGtlcm5lbCB1c2UgdGhlIHNhbWUgcmVzb2x1dGlvbiB1
c2VkIGJ5IGdydWIKR1JVQl9HRlhQQVlMT0FEX0xJTlVYPTY0MHg0ODAKCiMgVW5jb21tZW50IGlm
IHlvdSB3YW50IEdSVUIgdG8gcGFzcyB0byB0aGUgTGludXgga2VybmVsIHRoZSBvbGQgcGFyYW1l
dGVyIAojIGZvcm1hdCAicm9vdD0vZGV2L3h4eCIgaW5zdGVhZCBvZiAicm9vdD0vZGV2L2Rpc2sv
YnktdXVpZC94eHgiIAojR1JVQl9ESVNBQkxFX0xJTlVYX1VVSUQ9dHJ1ZQoKIyBVbmNvbW1lbnQg
dG8gZGlzYWJsZSBnZW5lcmF0aW9uIG9mIHJlY292ZXJ5IG1vZGUgbWVudSBlbnRyaWVzCkdSVUJf
RElTQUJMRV9SRUNPVkVSWT10cnVlCgojIFVuY29tbWVudCBhbmQgc2V0IHRvIHRoZSBkZXNpcmVk
IG1lbnUgY29sb3JzLiAgVXNlZCBieSBub3JtYWwgYW5kIHdhbGxwYXBlciAKIyBtb2RlcyBvbmx5
LiAgRW50cmllcyBzcGVjaWZpZWQgYXMgZm9yZWdyb3VuZC9iYWNrZ3JvdW5kLgojR1JVQl9DT0xP
Ul9OT1JNQUw9ImxpZ2h0LWJsdWUvYmxhY2siCiNHUlVCX0NPTE9SX0hJR0hMSUdIVD0ibGlnaHQt
Y3lhbi9ibHVlIgoKIyBVbmNvbW1lbnQgb25lIG9mIHRoZW0gZm9yIHRoZSBnZnggZGVzaXJlZCwg
YSBpbWFnZSBiYWNrZ3JvdW5kIG9yIGEgZ2Z4dGhlbWUKI0dSVUJfQkFDS0dST1VORD0iL3BhdGgv
dG8vd2FsbHBhcGVyIgojR1JVQl9USEVNRT0iL3BhdGgvdG8vZ2Z4dGhlbWUiCgojIFVuY29tbWVu
dCB0byBnZXQgYSBiZWVwIGF0IEdSVUIgc3RhcnQKI0dSVUJfSU5JVF9UVU5FPSI0ODAgNDQwIDEi
CgojR1JVQl9TQVZFREVGQVVMVD0idHJ1ZSIK
--14dae93b59b659b23704d7470c67
Content-Type: application/octet-stream; name=grub-install-version
Content-Disposition: attachment; filename=grub-install-version
Content-Transfer-Encoding: base64
X-Attachment-Id: f_hduo34de2

Z3J1Yi1pbnN0YWxsIChHUlVCKSAyLjAwCg==
--14dae93b59b659b23704d7470c67--

