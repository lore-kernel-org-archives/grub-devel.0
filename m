Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FjQHw-0004QA-G6
	for mharc-grub-devel@gnu.org; Thu, 25 May 2006 20:34:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FjQHu-0004Ne-PJ
	for grub-devel@gnu.org; Thu, 25 May 2006 20:34:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FjQHs-0004N6-8t
	for grub-devel@gnu.org; Thu, 25 May 2006 20:34:45 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FjQHs-0004N3-41
	for grub-devel@gnu.org; Thu, 25 May 2006 20:34:44 -0400
Received: from [66.160.141.149] (helo=luna)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FjQMe-0005ta-7u
	for grub-devel@gnu.org; Thu, 25 May 2006 20:39:40 -0400
Received: from [141.117.174.128] (unknown [141.117.174.128])
	by luna (Postfix) with ESMTP id D7555C7A21
	for <grub-devel@gnu.org>; Thu, 25 May 2006 20:34:39 -0400 (EDT)
Mime-Version: 1.0 (Apple Message framework v746.2)
In-Reply-To: <4475798D.4040407@nic.fi>
References: <002901c67fab$ddb416a0$da01a8c0@p4> <4475798D.4040407@nic.fi>
Content-Type: text/plain; charset=ISO-8859-1; delsp=yes; format=flowed
Message-Id: <31A7CB00-4E1A-485D-922A-606650A8F410@rockymedia.ca>
Content-Transfer-Encoding: quoted-printable
From: "John S." <john@rockymedia.ca>
Date: Thu, 25 May 2006 20:34:38 -0400
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.746.2)
Subject: Re: GUI Work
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
X-List-Received-Date: Fri, 26 May 2006 00:34:47 -0000

I'm trying to get myself started in all of this, but I have a ton of =20
questions.  You'll have to forgive me if they are obvious, but this =20
is my first time looking at the grub source.

Also I have never written code this low-level (on a PC) before.  My =20
most relevant experience would probably be writing some ms-dos games, =20=

which is similar but I'm assuming theres a ton of differences.  So =20
please forgive me if I don't know all of the concepts yet.

So here are the questions:

How much of the video API has been written?

What exactly does the file vbe.c do?  I'm assuming it implements a =20
VESA BIOS Extension interface that we can use when writing the API =20
functions.  Please correct me if I'm wrong.  Also how much work is =20
required on this set of code?

If the API has already been started which file is it in?  if it has =20
not, which file should be created for it? how about /video/i386/pc/=20
api.c ?

A ton of questions I know, but I'm a fast learner and should be =20
caught up soon enough.


On 25-May-06, at 5:31 AM, Vesa J=E4=E4skel=E4inen wrote:

> John S. wrote:
>>  I am interested in getting involved with GRUB and was wondering what
>> work has been done on implementing a GUI for GRUB 2.
>> If anyone is working on it right now, could you please let me know =20=

>> how I
>> can help.
>
> Hi,
>
> I have been doing preparations for it by introducing Video API to =20
> GRUB 2
> (http://grub.enbug.org/VideoSubsystem). It is still being fine tuned,
> but basic design of the GUI could be started by now.
>
> If you search archives from this mailing list you can notice some
> messages about it. Here are some links that you should check out:
>
> http://lists.gnu.org/archive/html/grub-devel/2006-04/msg00056.html
> http://lists.gnu.org/archive/html/grub-devel/2006-05/msg00008.html
>
> Thanks,
> Vesa J=E4=E4skel=E4inen
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



