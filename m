Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P284f-0004CW-Vd
	for mharc-grub-devel@gnu.org; Sat, 02 Oct 2010 15:48:50 -0400
Received: from [140.186.70.92] (port=33254 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P284c-0004CR-Q3
	for grub-devel@gnu.org; Sat, 02 Oct 2010 15:48:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tomdavies04@yahoo.co.uk>) id 1P284b-0003gm-Kx
	for grub-devel@gnu.org; Sat, 02 Oct 2010 15:48:46 -0400
Received: from web24107.mail.ird.yahoo.com ([87.248.114.171]:36378)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <tomdavies04@yahoo.co.uk>) id 1P284b-0003er-AK
	for grub-devel@gnu.org; Sat, 02 Oct 2010 15:48:45 -0400
Received: (qmail 16523 invoked by uid 60001); 2 Oct 2010 19:48:43 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.co.uk; s=s1024;
	t=1286048923; bh=tzW45xiXinHGdjUoHJxbvqSMxddC0XR19bGNJ7deGew=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=kOFLM7zWiMtczIRU8nCxzVN6fi1NCg3L7E26draC9JGkdJPwIwe+RFWyVoXpFgjq27zFgk9vZVquCpy77kJfqqAc/UnUL+S+wiyH+3Fk++Ye30IDFNnySPvUOQYvVmDqwwINOn7MsRWF86cyfuddCi8tbR6ZDzC2uEnGbTohf/k=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.co.uk;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=r3sqb5MKiDnblMEj0P7S1DWUbAu3gK/gXTN0sWXiQZtqS/0q/64wmx5Yd6LMq3pfT7HBsy9cttUjNh7DGrQLT2bsseHz1Wn+Nnba8+waCpJE2G5QR/aGlosJiBzCKpR7zTGLbALLFvnIhNqLwPMKT0cYUowzUnCz/6DqdvyYj9Q=;
Message-ID: <794008.13808.qm@web24107.mail.ird.yahoo.com>
X-YMail-OSG: 48GKSQ8VM1k7KmGDSybcJI96RVBVXqkzrcsTsUJnTtbym6i
	JVIADo8_BfQkOKMpYJoT8xqnVPQQu5stu77685R_F_Ha7syE5WNNx8Sc7ev4
	QB37cZvvnvSIvNIkLli7KG_5iuk7WEQd0rGo8PIrtsNDU3GZFalw2RUQ6pjT
	_.dia96cSfWZkiYpS_gj1YJu_lwyy1z8szpC2LdHx4nSNEkYDl7ZOlG6wCi0
	3tOlJ_gIT0bxKAuc.ptoW9lrIAVNQz0jHZi9BYIRwwoGV5xf97IrLIpggSya U
Received: from [78.105.201.166] by web24107.mail.ird.yahoo.com via HTTP;
	Sat, 02 Oct 2010 19:48:43 GMT
X-Mailer: YahooMailRC/497 YahooMailWebService/0.8.105.279950
Date: Sat, 2 Oct 2010 19:48:43 +0000 (GMT)
From: Tom Davies <tomdavies04@yahoo.co.uk>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: FreeBSD 6.x (1)
Subject: jpeg image does not show in background
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 02 Oct 2010 19:48:47 -0000

Hi :)=0A=0AFrom experiences with my company's website i would say convert t=
he image from =0Ajpg to png asap while you have it as good as it will ever =
get.  For the website =0Ai then try to clean the image up a bit if possible=
 (given time limitations & =0Alikely size of useful final image).  After th=
at any cropping or re-sizing causes =0Aless damage to the image.=0A=0AMost =
cameras default to jpegs which are generally pretty good nowadays, it's =0A=
only when you start messign with the image that problems creep in so doing =
a =0Aconversion to a better format seems sensible early on in the process.=
=0A=0AJpg is a horrible format but previously cameras used to use even wors=
e quirky =0Aformats that were difficult to convert into anything useful.  T=
hey used to also =0Aallow slightly more knowledgeable people to switch to b=
itmaps were much better =0Abut back then it meant a camera conly hold about=
 4 images or something stupid.=0A=0AJust because a lot of people use a part=
icular thing does not mean that it is the =0Abest thing to use.  Generally =
i would rather ask experts that work with a =0Avariety of similar things a =
lot and ask them which they prefer and why.  Often =0Athe answers are that =
1 thin is better for some stuff while another is better for =0Aother circum=
stances.=0A=0ATake Windows for example.  A LOT of people use Windows so doe=
s that mean that =0AWindows is the best? Imo that would raise the question =
"best at what?".  =0ACertainly it is not the best server OS!  I would argue=
 that on most criteria =0Athat makes Windows the "best" DamnVulnerableLinux=
 would be better.=0A=0AI don't know how to reply to the list properly.  I t=
ried the instructions as =0Abest i could and experimented but this is the o=
nly way that seems to work.  I =0Ahit "reply" and then copy&paste into the =
subject line.  Someone magically and =0Akindly sorts it for m from there.  =
If there is someway of getting this stupid =0Ayahoo thing to give a better =
result then please let me know.=0A=0ARegards from=0ATom :)=0A=0A=0A=0A     =
 

