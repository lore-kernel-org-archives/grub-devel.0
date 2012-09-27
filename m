Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1THGgz-0008Ri-0p
	for mharc-grub-devel@gnu.org; Thu, 27 Sep 2012 12:12:01 -0400
Received: from eggs.gnu.org ([208.118.235.92]:59052)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tomdavies04@yahoo.co.uk>) id 1THGgu-0008Qr-DU
	for grub-devel@gnu.org; Thu, 27 Sep 2012 12:12:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tomdavies04@yahoo.co.uk>) id 1THGgs-0004p6-U0
	for grub-devel@gnu.org; Thu, 27 Sep 2012 12:11:56 -0400
Received: from nm8-vm0.bullet.mail.ird.yahoo.com ([77.238.189.203]:24418)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <tomdavies04@yahoo.co.uk>) id 1THGgs-0004ov-K2
	for grub-devel@gnu.org; Thu, 27 Sep 2012 12:11:54 -0400
Received: from [77.238.189.232] by nm8.bullet.mail.ird.yahoo.com with NNFMP;
	27 Sep 2012 16:11:53 -0000
Received: from [212.82.108.249] by tm13.bullet.mail.ird.yahoo.com with NNFMP;
	27 Sep 2012 16:11:53 -0000
Received: from [127.0.0.1] by omp1014.mail.ird.yahoo.com with NNFMP;
	27 Sep 2012 16:11:53 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 112140.92946.bm@omp1014.mail.ird.yahoo.com
Received: (qmail 31863 invoked by uid 60001); 27 Sep 2012 16:11:52 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.co.uk; s=s1024;
	t=1348762312; bh=WUGZnMmy2IhN0/HvLtBscmJe5uRe0rgxJY9KudUuQTg=;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=6FmunljlZlCJfYLIQC6nvxcuNMABiFYr3rZOtFKyxQYV7dXE8mEyp/ND6gZhIl/7Z5DxFAi4NLQaFakzMCe2u0B0Xe9M+BK1qTPprZpexUGLPp8tTZ3ibA8772BQjnKZZ6kbch4u6wiGClFJneZtbvtdfDQlgRHN6SDdbQ2OGFw=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.co.uk;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=JwZrKt3G9BwP2jbTv64AZlZtJmmv0wNBUUa/b/NqRMESNOcuwz1GFKJNpGYOTdjidwgv+ZuK0piRTmwac+dAFj0Up6rZynLmFPDugxu+xZN0ESXyfS3LtP4dRg+KvCzaROZCaKGxhH+BRSD+gB5JQ5JEoWfUY6UzELv1Ol4RVGs=;
X-YMail-OSG: saKd5XoVM1lQ9S1AGTagzc4JTy6osppcrLSRucw66R8B5Wx
	8QA4Jy0e_SOc6IYeeG20O8ZmLgJGGfn7bAsFFz0tLPnAVFzSq_Trr8SNSFe1
	Da8dY8fhjfvw5Gx5.ynZqUblMJdolK4xkNYL1bfUonj_jPBwD5kZMjxGmE8v
	F.Gn3KTtGG2bX__7sgh4hbjiTPzAHHnM4Wse321iU8so4N2guKJpfyLFtVDy
	UwAuN5uwcMviajwDYtXlLCwMpyOuVv9OEWWN5_Ialyk.hnb.YlFK59UkKMSq
	uvd82JBhZuPVpG3FTes03nsG_vov1R4nKLHuUVW3jdzPUr8i67sAvEmBSn6E
	60sjbzHiEfEc5kJChqkwxb3QLGH.Qt8V6ZKRBRQo3QCD2OiWUKHu3NPEJdGu
	Qa0Jxrg3vMwGiw8HoH6b9kU3.A0jo_X_RTHmdb.4IwQIwMBet4SNP.is-
Received: from [81.133.5.94] by web28902.mail.ir2.yahoo.com via HTTP;
	Thu, 27 Sep 2012 17:11:51 BST
X-Mailer: YahooMailWebService/0.8.121.434
References: <mailman.58.1348761613.15768.grub-devel@gnu.org>
Message-ID: <1348762311.31789.YahooMailNeo@web28902.mail.ir2.yahoo.com>
Date: Thu, 27 Sep 2012 17:11:51 +0100 (BST)
From: Tom Davies <tomdavies04@yahoo.co.uk>
Subject: Re: [2.00] grub-install use on UEFI system?
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
In-Reply-To: <mailman.58.1348761613.15768.grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="-244888527-3992928-1348762311=:31789"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 77.238.189.203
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
X-List-Received-Date: Thu, 27 Sep 2012 16:12:00 -0000

---244888527-3992928-1348762311=:31789
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable

Hi :)=0AI think the problem is that there are so few people in the document=
ation team.=A0 Is there anyone in it?=A0 =0A=0A=0AAndrey, it might be best =
to find how to do the changes directly and do the other changes that other =
people have reported at the same time.=A0 I suspect that if you work on the=
 documentation directly you increase the doc's team's size by over 100% and=
 would be very much appreciated.=0ARegards from =0A=0ATom :)=A0 =0A=0A=0A=
=0A=0A=0A>What does it involve beyond submitting a patch for documentation?=
 I ask=0A>because a while back I sent small doc patch and as still there is=
 no=0A>response I am not sure - was content wrong, was submission wrong or=
=0A>documentation changes must go via different route.=0A>=0A>Thank you=0A>=
=0A>-andrey=0A>=0A>=0A>
---244888527-3992928-1348762311=:31789
Content-Type: text/html; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable

<html><body><div style=3D"color:#000; background-color:#fff; font-family:ar=
ial, helvetica, sans-serif;font-size:10pt"><div><span>Hi :)</span></div><di=
v style=3D"color: rgb(0, 0, 0); font-size: 13.3333px; font-family: arial,he=
lvetica,sans-serif; background-color: transparent; font-style: normal;">I t=
hink the problem is that there are so few people in the documentation team.=
&nbsp; Is there anyone in it?&nbsp; <br></div><div style=3D"color: rgb(0, 0=
, 0); font-size: 13.3333px; font-family: arial,helvetica,sans-serif; backgr=
ound-color: transparent; font-style: normal;"><br></div><div style=3D"color=
: rgb(0, 0, 0); font-size: 13.3333px; font-family: arial,helvetica,sans-ser=
if; background-color: transparent; font-style: normal;">Andrey, it might be=
 best to find how to do the changes directly and do the other changes that =
other people have reported at the same time.&nbsp; I suspect that if you wo=
rk on the documentation directly you increase the doc's team's size by over
 100% and would be very much appreciated.</div><div style=3D"color: rgb(0, =
0, 0); font-size: 13.3333px; font-family: arial,helvetica,sans-serif; backg=
round-color: transparent; font-style: normal;">Regards from <br></div><div =
style=3D"color: rgb(0, 0, 0); font-size: 13.3333px; font-family: arial,helv=
etica,sans-serif; background-color: transparent; font-style: normal;">Tom :=
)&nbsp; <br><span></span></div><div style=3D"color: rgb(0, 0, 0); font-size=
: 13.3333px; font-family: arial,helvetica,sans-serif; background-color: tra=
nsparent; font-style: normal;"><br><span></span></div><div style=3D"color: =
rgb(0, 0, 0); font-size: 13.3333px; font-family: arial,helvetica,sans-serif=
; background-color: transparent; font-style: normal;"><br><span></span></di=
v><div style=3D"color: rgb(0, 0, 0); font-size: 13.3333px; font-family: ari=
al,helvetica,sans-serif; background-color: transparent; font-style: normal;=
"><span></span><br></div><div style=3D"color: rgb(0, 0, 0); font-size:
 13.3333px; font-family: arial,helvetica,sans-serif; background-color: tran=
sparent; font-style: normal;"><blockquote style=3D"border-left: 2px solid r=
gb(16, 16, 255); margin-left: 5px; margin-top: 5px; padding-left: 5px;"><di=
v style=3D"font-family: arial, helvetica, sans-serif; font-size: 10pt;"><di=
v style=3D"font-family: times new roman, new york, times, serif; font-size:=
 12pt;"><br>What does it involve beyond submitting a patch for documentatio=
n? I ask<br>because a while back I sent small doc patch and as still there =
is no<br>response I am not sure - was content wrong, was submission wrong o=
r<br>documentation changes must go via different route.<br><br>Thank you<br=
><br>-andrey<br><br><br> </div> </div> </blockquote></div>   </div></body><=
/html>
---244888527-3992928-1348762311=:31789--

