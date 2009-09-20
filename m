Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MpGGH-0004XF-Lp
	for mharc-grub-devel@gnu.org; Sun, 20 Sep 2009 02:51:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MpGGF-0004Tf-DL
	for grub-devel@gnu.org; Sun, 20 Sep 2009 02:51:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MpGGD-0004Qy-Ss
	for grub-devel@gnu.org; Sun, 20 Sep 2009 02:51:02 -0400
Received: from [199.232.76.173] (port=60451 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MpGGD-0004Qv-Ol
	for grub-devel@gnu.org; Sun, 20 Sep 2009 02:51:01 -0400
Received: from mx20.gnu.org ([199.232.41.8]:15513)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <richardvoigt@gmail.com>)
	id 1MpGGD-0008MF-6z
	for grub-devel@gnu.org; Sun, 20 Sep 2009 02:51:01 -0400
Received: from fg-out-1718.google.com ([72.14.220.152])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1MpGGC-0005zg-Jd
	for grub-devel@gnu.org; Sun, 20 Sep 2009 02:51:00 -0400
Received: by fg-out-1718.google.com with SMTP id e21so534669fga.12
	for <grub-devel@gnu.org>; Sat, 19 Sep 2009 23:50:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=pb5QUSdK8MjcRmVb7dx1b+uDJNIa+/1cNu5rHZyfeOc=;
	b=DtyWONUSl/A9m8J2cgaTSWUA6VqdbXPtWfxql9f2fTiDla/hNNAbLxUK3WSK3km93D
	2g/lQURZBPLHEXVo/a4MV82zqN/24sedxwhSVA9mtvadYAq/HIAPooLKBv1o5cTQkaAu
	y3/HUSnhVZrI3y6JEHk3sAW+S0rXowHxp0AqQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=jURVX4fVdVp3Z1kvXkO3mKYdd1yZyVjiZQ+lOtkskOa6T1Tw7/Yoz6P71YR1av6C98
	uxw6M2K+gOR9O/fOuaqI+amqnMyxFma1/W9580kAvGzAsQnqnSbEI79+v+EfymBY9Dqo
	936DkPd6fjk6s4SEcDo3103f/uLyHamDrOPpc=
MIME-Version: 1.0
Received: by 10.239.179.98 with SMTP id c34mr233772hbg.17.1253429458419; Sat, 
	19 Sep 2009 23:50:58 -0700 (PDT)
In-Reply-To: <20090919220917.GE13423@riva.ucam.org>
References: <c202cdf80909120705u58aff93x7215a2eb5252b044@mail.gmail.com>
	<20090914153537.GB25403@thorin>
	<c202cdf80909140844t1230b0fatf1a698d560f87fdf@mail.gmail.com>
	<20090919211049.GB16223@thorin> <20090919220917.GE13423@riva.ucam.org>
Date: Sun, 20 Sep 2009 01:50:58 -0500
Message-ID: <2e59e6970909192350n4b8e67edv52c89ce471d20a24@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH]: Save boot record before writing to the dest_drive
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
X-List-Received-Date: Sun, 20 Sep 2009 06:51:04 -0000

On Sat, Sep 19, 2009 at 5:09 PM, Colin Watson <cjwatson@ubuntu.com> wrote:
> On Sat, Sep 19, 2009 at 11:10:49PM +0200, Robert Millan wrote:
>> I'm sorry, but I really see very limited usefulness in this. =C2=A0It's =
only
>> potentially useful to expert users, but those should know how to backup
>> sectors in their disk already.
>
> Of course, like many restore facilities, it's only useful if you
> remembered or realised that you needed to do the backup before the data
> was overwritten ...

As a user of grub, I think that automatically making a backup is nice,
as long as:
(1) I can specify not to make the backup
(2) It doesn't overwrite any existing file unless I explicitly specify
the filename

>
> It would be nice to have a straightforward answer to the sort of bug
> report that goes "argh, I installed Debian/Ubuntu and it ate the special
> magic boot loader I carefully installed there five years ago", I must
> admin.
>
> --
> Colin Watson =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 [=
cjwatson@ubuntu.com]
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


