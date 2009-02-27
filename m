Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ld6Vd-0004A5-Oe
	for mharc-grub-devel@gnu.org; Fri, 27 Feb 2009 12:28:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ld6Vb-00045Q-Iu
	for grub-devel@gnu.org; Fri, 27 Feb 2009 12:28:23 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ld6Va-00042n-H3
	for grub-devel@gnu.org; Fri, 27 Feb 2009 12:28:22 -0500
Received: from [199.232.76.173] (port=47320 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ld6Va-00042J-9d
	for grub-devel@gnu.org; Fri, 27 Feb 2009 12:28:22 -0500
Received: from mail-gx0-f160.google.com ([209.85.217.160]:42641)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <aleaxander@gmail.com>) id 1Ld6VZ-00007f-TU
	for grub-devel@gnu.org; Fri, 27 Feb 2009 12:28:22 -0500
Received: by gxk4 with SMTP id 4so2826447gxk.18
	for <grub-devel@gnu.org>; Fri, 27 Feb 2009 09:28:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=6HFbFdD9hVfmVQEJkiDXxzhK3nNMvoboLZB+GY3ha8o=;
	b=SuvGEliwpWOOQDdem/dSZtbG0Ov1SrE1SX2O2YDpZil0yEypYV0K5hZQ6ML6kFK70t
	A9nYJ1FVhL5r/bYIuM9Kj7HYnZv8hyRqG9nnQKIumVobD8d3yOSy13whP0f+2Cibz80g
	wkwn8PTyhmrh5QnTKKWYV3Cq+BygGsQJUFD5M=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=jqtP1Djp8dZGlfR39w707/7cF2XhksTGdXHji/YMHN0hxD7oYUFl93NbR29ip68K6D
	TOWMubSK8rZkSp7DW7Qmd72WNMBeQN/PXsZ8edyMhWNBW2VuS33GqARc1TJETGk85pj6
	TMTHXh1ikR/pX0yzbMKNbYMcB15ecli411R1o=
MIME-Version: 1.0
Received: by 10.151.147.17 with SMTP id z17mr4344515ybn.52.1235755701164; Fri, 
	27 Feb 2009 09:28:21 -0800 (PST)
Date: Sat, 28 Feb 2009 01:28:21 +0800
Message-ID: <b741c2440902270928w6e0f5b12n4fc94b313dacc397@mail.gmail.com>
From: liu Aleaxander <aleaxander@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=00151750dafc98dc010463e9cb7f
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: How to getting normal mode?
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
X-List-Received-Date: Fri, 27 Feb 2009 17:28:24 -0000

--00151750dafc98dc010463e9cb7f
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi, all.

I'm reading the grub source code. and found  i got no idea how the grub
getting into the normal mode.

in file kern/main.c
/* Load the normal mode module.  */
  grub_load_normal_mode ();

  /* Enter the rescue mode.  */
  grub_enter_rescue_mode ();

I think the grub_load_normal_mode() function just will load the normal.mod
if find. but i have no idea how to execute it even though the function's
comment said execute the normal mode if possible.

As i excepted, the above function will not lead the grub getting into normal
mode, so it execute the next function grub_enter_rescue_mode. Yeah, i have
no doubt it wouldn't go there.

Then, we are in rescue mode. and in the function's entry, it also will try
to getting into normal mode by invoke the function attemp_normal_mode.

while this function is simple too.  it just found the normal mode from the
rescue command list, if found, execute it's cmd function. Yeah, that's
clear, but the things are, there are no such normal cmd in the rescue
command list, then how can the grub get into the normal mode? (finally, as i
excepted , it got no preblem getting into rescue mode.)

I'm sorry to borther you for just a simple question.

--00151750dafc98dc010463e9cb7f
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi, all.<br><br>I&#39;m reading the grub source code. and found=A0 i got no=
 idea how the grub getting into the normal mode.<br><br>in file kern/main.c=
<br>/* Load the normal mode module.=A0 */<br>=A0 grub_load_normal_mode ();<=
br>
=A0 <br>=A0 /* Enter the rescue mode.=A0 */<br>=A0 grub_enter_rescue_mode (=
);<br><br>I think the grub_load_normal_mode() function just will load the n=
ormal.mod if find. but i have no idea how to execute it even though the fun=
ction&#39;s comment said execute the normal mode if possible.<br>
<br>As i excepted, the above function will not lead the grub getting into n=
ormal mode, so it execute the next function grub_enter_rescue_mode. Yeah, i=
 have no doubt it wouldn&#39;t go there.<br><br>Then, we are in rescue mode=
. and in the function&#39;s entry, it also will try to getting into normal =
mode by invoke the function attemp_normal_mode. <br>
<br>while this function is simple too.=A0 it just found the normal mode fro=
m the rescue command list, if found, execute it&#39;s cmd function. Yeah, t=
hat&#39;s clear, but the things are, there are no such normal cmd in the re=
scue command list, then how can the grub get into the normal mode? (finally=
, as i excepted , it got no preblem getting into rescue mode.)<br>
<br>I&#39;m sorry to borther you for just a simple question.<br>

--00151750dafc98dc010463e9cb7f--


