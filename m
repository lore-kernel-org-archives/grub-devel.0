Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JE8xo-0008Ay-7q
	for mharc-grub-devel@gnu.org; Sun, 13 Jan 2008 14:57:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JE8xm-0008Af-BW
	for grub-devel@gnu.org; Sun, 13 Jan 2008 14:57:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JE8xk-0008AT-W6
	for grub-devel@gnu.org; Sun, 13 Jan 2008 14:57:45 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JE8xk-0008AQ-Qo
	for grub-devel@gnu.org; Sun, 13 Jan 2008 14:57:44 -0500
Received: from ns39764.ovh.net ([91.121.25.85] helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1JE8xk-00006j-Ks
	for grub-devel@gnu.org; Sun, 13 Jan 2008 14:57:44 -0500
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 69B773EB24
	for <grub-devel@gnu.org>; Sun, 13 Jan 2008 21:03:08 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 13 Jan 2008 20:57:43 +0100
User-Agent: KMail/1.9.4
References: <20080108115758.GA4270@thorin> <1199915993.14851.1.camel@dv>
	<87bq7pha7e.fsf@xs4all.nl>
In-Reply-To: <87bq7pha7e.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200801132057.43222.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: revision control of `configure'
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
X-List-Received-Date: Sun, 13 Jan 2008 19:57:46 -0000

On Sunday 13 January 2008 19:06, Marco Gerards wrote:
> Pavel Roskin <proski@gnu.org> writes:
> > On Tue, 2008-01-08 at 12:57 +0100, Robert Millan wrote:
> >> http://cvs.savannah.gnu.org/viewvc/grub2/configure?root=grub&view=log
> >>
> >> Does it make sense to keep `configure' under revision control?  Almost
> >> every commit for unrelated things tends to change the whole thing.
> >
> > I suggested it in the days of GRUB 1 but my suggestion didn't get any
> > support.
>
> Personally, I do not care much.  It's annoying to make sure unwanted
> changed slip in.  I have no strong opinion, but would prefer it is not
> under revision control.

We should keep it. The concept is that the user should be able to build and 
test the trunk without installing too many development tools.

Nowadays, we don't use any cutting-edge features, so this might be not that 
important. But when we used Automake in GRUB Legacy, we had to deploy some 
features present only in newer versions of Automake, so the version 
requirement was very severe. This made the lives of testers uncomfortable.

Okuji


