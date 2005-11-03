Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EXoMw-0004he-Ce
	for mharc-grub-devel@gnu.org; Thu, 03 Nov 2005 18:19:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EXoMu-0004h2-LJ
	for grub-devel@gnu.org; Thu, 03 Nov 2005 18:19:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EXoMi-0004dP-QX
	for grub-devel@gnu.org; Thu, 03 Nov 2005 18:19:40 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EXoMi-0004dJ-La
	for grub-devel@gnu.org; Thu, 03 Nov 2005 18:19:28 -0500
Received: from [148.87.122.30] (helo=rgminet01.oracle.com)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EXoMh-0004XU-9i
	for grub-devel@gnu.org; Thu, 03 Nov 2005 18:19:28 -0500
Received: from rgmsgw01.us.oracle.com (rgmsgw01.us.oracle.com [138.1.186.51])
	by rgminet01.oracle.com (Switch-3.1.6/Switch-3.1.6) with ESMTP id
	jA3NJLLp004508
	for <grub-devel@gnu.org>; Thu, 3 Nov 2005 16:19:21 -0700
Received: from rgmsgw01.us.oracle.com (localhost.localdomain [127.0.0.1])
	by rgmsgw01.us.oracle.com (Switch-3.1.7/Switch-3.1.7) with ESMTP id
	jA3NJKGJ019414
	for <grub-devel@gnu.org>; Thu, 3 Nov 2005 16:19:20 -0700
Received: from ca-server1.us.oracle.com (ca-server1.us.oracle.com
	[139.185.118.41])
	by rgmsgw01.us.oracle.com (Switch-3.1.7/Switch-3.1.7) with ESMTP id
	jA3NJKgs019406
	(version=TLSv1/SSLv3 cipher=DES-CBC3-SHA bits=168 verify=NO)
	for <grub-devel@gnu.org>; Thu, 3 Nov 2005 16:19:20 -0700
Received: from mfasheh by ca-server1.us.oracle.com with local (Exim 4.53)
	id 1EXoMa-00015y-1g
	for grub-devel@gnu.org; Thu, 03 Nov 2005 15:19:20 -0800
Date: Thu, 3 Nov 2005 15:19:20 -0800
From: Mark Fasheh <mark.fasheh@oracle.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20051103231920.GB28731@ca-server1.us.oracle.com>
References: <20051103221542.GA28731@ca-server1.us.oracle.com>
	<87vez9xsin.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87vez9xsin.fsf@student.han.nl>
Organization: Oracle Corporation
User-Agent: Mutt/1.5.11
X-Brightmail-Tracker: AAAAAQAAAAI=
X-Whitelist: TRUE
Subject: Re: OCFS2 support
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
X-List-Received-Date: Thu, 03 Nov 2005 23:19:41 -0000

Hi,
On Thu, Nov 03, 2005 at 11:42:40PM +0100, Marco Gerards wrote:
> A consistent coding style is quite important for us.  Would it be a
> problem for you to have a look at the GCS and make the required
> changes to your code?  If you need any help, pointers, etc. I am more
> than willing to help.
Yeah no problem at all. If you don't mind, it'd help alot if you could point
out the problems - I thought I was being very thorough but clearly I was
wrong :)

Basically with respect to coding style I copied what I saw in ext2.c /
xfs.c. Also, I set the emacs c-style to 'gnu'.

Maybe there's a .indent file or something I could run it through?

> A more important issue is the copyright.  For GRUB 2 all copyrights
> are assigned to the FSF.  Would it be possible to do this for your
> code as well?  I assume it would mean Oracle has to agree with this.
I suspect this will be ok - my boss is contacting our legal department to
make sure.
	--Mark

--
Mark Fasheh
Senior Software Developer, Oracle
mark.fasheh@oracle.com


