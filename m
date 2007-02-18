Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HIvck-0003RV-0A
	for mharc-grub-devel@gnu.org; Sun, 18 Feb 2007 18:39:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HIvci-0003RC-4b
	for grub-devel@gnu.org; Sun, 18 Feb 2007 18:39:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HIvcg-0003Qo-Rz
	for grub-devel@gnu.org; Sun, 18 Feb 2007 18:39:15 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HIvcg-0003Ql-Na
	for grub-devel@gnu.org; Sun, 18 Feb 2007 18:39:14 -0500
Received: from nz-out-0506.google.com ([64.233.162.228])
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1HIvcg-0003kY-CF
	for grub-devel@gnu.org; Sun, 18 Feb 2007 18:39:14 -0500
Received: by nz-out-0506.google.com with SMTP id s1so1421057nze
	for <grub-devel@gnu.org>; Sun, 18 Feb 2007 15:39:13 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=KF5i4bq7Sfj7zoPWcP/csWFvfmfrHh5e9URPk4c2hu3wje1xBgpzpmRXmXr4iHjo9EDhT9j5UG5sNb+TNkZ3mVDvGGySDYvPu4PcD4nvKaxmy6StUqZkpTajg6LDVtyVGuy/75EBEC7i/MoL9w2J6g1cxdyg3wfKOGeezlZcsfo=
Received: by 10.65.185.13 with SMTP id m13mr8573792qbp.1171841953751;
	Sun, 18 Feb 2007 15:39:13 -0800 (PST)
Received: by 10.64.125.13 with HTTP; Sun, 18 Feb 2007 15:39:13 -0800 (PST)
Message-ID: <9f50a7a00702181539h5fe1050y950cbf68fa7b8c5c@mail.gmail.com>
Date: Sun, 18 Feb 2007 17:39:13 -0600
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <9f50a7a00702171441y41550ed5pf9b0d754c39b3c9f@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <9f50a7a00702102327j239243a9k47a66ba5cc187e36@mail.gmail.com>
	<87odnzlczs.fsf@xs4all.nl>
	<9f50a7a00702171441y41550ed5pf9b0d754c39b3c9f@mail.gmail.com>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: grub config file reading is busted in CVS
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
X-List-Received-Date: Sun, 18 Feb 2007 23:39:16 -0000

I've found the problem. It's from your patch commited in December.
http://lists.gnu.org/archive/html/commit-grub/2006-12/msg00002.html
http://cvs.savannah.gnu.org/viewcvs/grub2/normal/main.c?cvsroot=grub&r1=1.18&r2=1.19

The code block from main.c in function read_config_file() is where things start:

 if (nested)
  	     grub_env_set_data_slot ("menu", newmenu);
  	   else
  	     newmenu = grub_env_get_data_slot ("menu");

The path taken is the "else" path. So it's doing
grub_env_get_data_slot ("menu") .. well the problem is "menu" is never
set anywhere.

The calling order is:
grub_normal_execute()
grub_readconfig_file()
grub_env_get_data_slot()

Though I'm very confused of how to exactly fix this with the logic in the patch.


On 2/17/07, Jerone Young <jerone@gmail.com> wrote:
> I will try it out and get some output from it.
>
> On 2/12/07, Marco Gerards <mgerards@xs4all.nl> wrote:
> > "Jerone Young" <jerone@gmail.com> writes:
> >
> > > Trying to get grub to read from grub.cfg file with the current code in
> > > CVS appears to be busted.  Release 1.95 works fine and can read the
> > > grub.cfg file without a problem automatically. But with code in CVS it
> > > nolonger reads it automatically (meaning no nice bootup menu), and if
> > > you do read it in via the "configfile" command you get to the menu,
> > > BUT it will not load the kernel from the configuration (this config
> > > file works fine with 1.95 release). If you try and load from the menu
> > > you get "error: You need to load the kernel first.". Any ideas what
> > > may be causing this in CVS, is there active development on some pieces
> > > not yet done ?
> >
> > It is very likely my latest commit broke some things.  I did change
> > code related to all this.
> >
> > Can you reproduce this somehow using grub-emu?
> >
> > --
> > Marco
> >
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
>


