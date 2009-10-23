Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N1EE0-0000cQ-Lb
	for mharc-grub-devel@gnu.org; Fri, 23 Oct 2009 03:06:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N1EDy-0000ZX-0T
	for grub-devel@gnu.org; Fri, 23 Oct 2009 03:06:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N1EDt-0000Vv-1x
	for grub-devel@gnu.org; Fri, 23 Oct 2009 03:06:09 -0400
Received: from [199.232.76.173] (port=54677 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N1EDs-0000Vj-Ua
	for grub-devel@gnu.org; Fri, 23 Oct 2009 03:06:04 -0400
Received: from mail-px0-f192.google.com ([209.85.216.192]:45028)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N1EDs-0005Lf-EH
	for grub-devel@gnu.org; Fri, 23 Oct 2009 03:06:04 -0400
Received: by pxi30 with SMTP id 30so1836751pxi.14
	for <grub-devel@gnu.org>; Fri, 23 Oct 2009 00:06:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=PO0QfGB6Zh6lnYhzAuXtv9OtDjzCieVAFF7WM+EQ0b0=;
	b=B8VsslYtOMUPGvMirm6+fpEW99kz/+E1Y7O1jum1YL0LgBC05kqSzmUCh9P7r5GDIy
	BHQLKan7ENkQ4MPAx5kqS/WyR9aeNQnEFKiA9jXYKmZptvGqbnbIoEcSvMOTQk0/BhX6
	YXCVjTuSUqXo7dWGJKi05mRXHpwIzg96Yqoew=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=BgwGRKkM07LCLOVshrTZH1OBz+estH8FTY0xULRCQ1Shy63q2+912IoSqfzMvOrxZA
	YX3E3fi9ZkywNPEgV9zRrhTwQYYB1W1eEY5SQRLKWiK1aCvWPGJhj8IUba3m/t0VadKx
	Wb2bVHOS2uP1iYivz09WEio6PmUkzGYoEg4EU=
MIME-Version: 1.0
Received: by 10.140.188.7 with SMTP id l7mr1870280rvf.79.1256281562128; Fri, 
	23 Oct 2009 00:06:02 -0700 (PDT)
In-Reply-To: <20091022221708.GA8123@thorin>
References: <ca0f59980910220217p11cfeb6x75895dd6c0935d89@mail.gmail.com>
	<20091022221708.GA8123@thorin>
Date: Fri, 23 Oct 2009 15:06:02 +0800
Message-ID: <ca0f59980910230006x7ae63b7fq5e220f98dccd83ca@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Experimental branch for GRUB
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
X-List-Received-Date: Fri, 23 Oct 2009 07:06:10 -0000

On Fri, Oct 23, 2009 at 6:17 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Thu, Oct 22, 2009 at 05:17:55PM +0800, Bean wrote:
>> Hi,
>>
>> I think it could be beneficial to have a experimental branch for GRUB.
>> Minor bug fixes can be applied to mainstream directly. But for big and
>> intrusive changes, such as the new menu system, we can place it in the
>> experimental branch first. Users interested in the latest fancy
>> feature can use the experimental branch, while more conservative users
>> can use mainstream code. When the code in experimental branch become
>> stable enough, we can integrate it back to the main repository.
>
> Sometimes I find myself in need of that too.
>
> As you probably noticed, I recently got started with GNU Bazaar (initiall=
y
> as part of my involvement with gNewSense). =A0There's now a Bazaar mirror=
 of
> GRUB SVN, and I'm beginning to use it to manage my own patchsets.
>
> I think it is natural that, since it's part of the GNU system, Bazaar is =
the
> first option to be taken into consideration for this task. =A0I think we =
all
> agree that while SVN is (and will continue to be) a good consensus soluti=
on
> for managing a trunk, it doesn't excel when it comes to branching.
>
> My experience with it is limited, but it seems to be capable of dealing
> with the workflow you're proposing (branching, resyncing, etc), and I hav=
e
> observed that its UI is quite simple and easy to figure out.
>
> Perhaps someone who's more seasoned than me in using Bazaar can provide
> his/her insight, or perhaps you'd like to play with it (if you haven't
> already) by branching off the mirror I just finished setting up (see my
> other mail).

Hi,

I take a quick look at bazaar, it seems to be working fine. However,
if we are to use bazaar, I suggest we host the project at launchpad,
for several reasons:

Launchpad have a nice web interface.

Launchpad can build ubuntu package from source code.

Like GITHUB, launchpad allows users to fork the project and work on
user branch. This is important for big patch as it usually go through
several few steps before completion.

We might want to create a unified repo for grub and grub-extra. As
grub doesn't  support external module building, split it in two parts
is not convenient for both developer and user. Therefore, we can
maintain an unified source tree in the experimental repo, and push
patch to the corresponding project when applied upstream.

We don't want to mix bug report for experiential feature with official
grub2. Launchpad has its own bug tracking system, we can use it to
process bug report concerning the experimental branch.

--=20
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


