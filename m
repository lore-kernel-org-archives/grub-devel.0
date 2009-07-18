Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSEkF-00085i-Nd
	for mharc-grub-devel@gnu.org; Sat, 18 Jul 2009 14:34:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSEkE-00084y-77
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:34:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSEk7-00083t-QI
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:34:48 -0400
Received: from [199.232.76.173] (port=57464 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSEk7-00083h-GE
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:34:43 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:54357)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MSEk6-0006RP-W2
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:34:43 -0400
Received: by bwz19 with SMTP id 19so1577526bwz.42
	for <grub-devel@gnu.org>; Sat, 18 Jul 2009 11:34:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=oP/3OHU+EnPwn1BqodSQS46+nnCAqroQBHD02RmtN3A=;
	b=LmULt7rwpS/d18Zly2WA2HYNszvFdqqw4Phq8gz5esEki7c13oNCMyqkyMNp14A4f5
	zdWMn9vyewa6iOWwBrsUzuKVom3Y3QF4S0VYxb+wRALY1yzhcxBlWbp0go+ErYyrbHBi
	r0bPlEb7e2rccUMgxlrWDQbfROFs62V3+d0go=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=FwyikCrfofvqMvKuD1TVRX4+SlnXgE+BjRQMP9RNNszDBlLK+5KpaZIm6EXYfbbvuz
	7eP7t+S1P/JlrqteBQizjD+BkFtfxsEPbY/KPIf1+xGAe7LZZy27C6N5eobmfgXSEgwu
	weKa3KzIZ7KBQuQXuw/OEYrLOv+x2aWNa/ePQ=
MIME-Version: 1.0
Received: by 10.204.116.8 with SMTP id k8mr2335283bkq.117.1247942081956; Sat, 
	18 Jul 2009 11:34:41 -0700 (PDT)
In-Reply-To: <20090718182258.GD8867@thorin>
References: <20090716034703.29978.94862.stgit@ct.roinet.com>
	<20090716034715.29978.53910.stgit@ct.roinet.com>
	<d7ead6de0907180817m4f36e2c3oafb3f420f5c4f1b8@mail.gmail.com>
	<20090718182258.GD8867@thorin>
Date: Sat, 18 Jul 2009 20:34:41 +0200
Message-ID: <d7ead6de0907181134y7f5041ccgcde897995afe2ab8@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 2/2] RFT: Remove ABS macro from boot/i386/pc/boot.S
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
X-List-Received-Date: Sat, 18 Jul 2009 18:34:50 -0000

On Sat, Jul 18, 2009 at 8:22 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Sat, Jul 18, 2009 at 05:17:10PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> On Thu, Jul 16, 2009 at 5:47 AM, Pavel Roskin<proski@gnu.org> wrote:
>> > ChangeLog:
>> >
>> > =A0 =A0 =A0 =A0* boot/i386/pc/boot.S: Remove ABS macro, it's useless n=
ow.
>> Could you wait before committing this patch? I'm currently making
>> grub2 compiling with gcc 2.95 supplied as a possibility (another one
>> is gcc 4.x) with haiku. The fixes are mostly also fixes for bad style.
>> Once I've finished I'll test this patch with gcc 2.95 to see if it
>> generates any problem with old systems
>
> What kind of changes does this require? =A0gcc 2.95 is ten years old. =A0=
I don't
> see a problem with supporting it if it comes really cheap, but I wouldn't
> like having to live with a set of kludges if it's only for the sake of
> keeping an old gcc around.
I'm compiling now the code on qemu and if I succeed I push it to my
git and break into patches. The most of changes are added checks for
compiler features to avoid passing incompatible options and avoid
mixing declarations with code and putting double semicolons.
>
> Aside from this, maybe someone should tell the Haiku folks that it won't
> cost them a dime in license fees to upgrade their gcc sometime :-)
>
Haiku can be compiled and can use either gcc 4.x or gcc2.95. The main
reason for them to keep gcc 2.95 possibility is the binary
compatibility with BeOS. As Fran=E7ois Revol explained me on IRC C++ ABI
changed from gcc2 to gcc3 and as BeOS and Haiku heavily rely on C++
it's impossible to launch BeOS apps under Haiku if it was compiled
with gcc4. Now there is also a possibility to compile haiku with gcc4
and some libraries compile additionally with gcc2 but currently it's
not a default. Anyway gcc4 is available on haiku and if it reveals
that supporing gcc2 is too expensive it's not really a problem
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


