Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8aCv-000156-48
	for mharc-grub-devel@gnu.org; Tue, 17 Jun 2008 08:22:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8aCu-00014z-5x
	for grub-devel@gnu.org; Tue, 17 Jun 2008 08:22:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8aCt-00014T-6F
	for grub-devel@gnu.org; Tue, 17 Jun 2008 08:22:39 -0400
Received: from [199.232.76.173] (port=56327 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8aCt-00014L-1w
	for grub-devel@gnu.org; Tue, 17 Jun 2008 08:22:39 -0400
Received: from aybabtu.com ([69.60.117.155]:53436)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K8aCs-0002g8-M9
	for grub-devel@gnu.org; Tue, 17 Jun 2008 08:22:38 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K8aAb-0004NW-Rj
	for grub-devel@gnu.org; Tue, 17 Jun 2008 14:20:18 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K8aCV-0003KG-Gn
	for grub-devel@gnu.org; Tue, 17 Jun 2008 14:22:15 +0200
Date: Tue, 17 Jun 2008 14:22:15 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080617122215.GB12117@thorin>
References: <1213576320.12833.3.camel@dv>
	<ca0f59980806152330l4345be3eu9ba33609e81c3e3b@mail.gmail.com>
	<20080616091535.GA17206@thorin>
	<ca0f59980806160403m3ac170b9u10df79138fdadb72@mail.gmail.com>
	<1213615227.6330.3.camel@localhost>
	<ca0f59980806160447h7875e703qb59902b1d05789ee@mail.gmail.com>
	<1213618146.6330.6.camel@localhost>
	<ca0f59980806160537k2f0f9171je3c70250f255b811@mail.gmail.com>
	<20080616213116.GC6108@thorin>
	<ca0f59980806161903y63a30b6m7e56da1fd367bfb3@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980806161903y63a30b6m7e56da1fd367bfb3@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [RFC] split floppy support off biosdisk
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
X-List-Received-Date: Tue, 17 Jun 2008 12:22:40 -0000

On Tue, Jun 17, 2008 at 10:03:15AM +0800, Bean wrote:
> >> I think lzo is working fine, we
> >> should avoid switching unless there is a good reason to do so.
> >
> > ISTR Okuji didn't like it;  can't remember why.
> 
> He is concerned about compression ratio, but doesn't mind in the end:
> 
> http://lists.gnu.org/archive/html/grub-devel/2007-12/msg00120.html

A problem I see here is that LZMA is licensed under GPLv2-only, so it'd
probably take a rewrite of the decompressor for us to use it, or ask the
author to make it "or later".

By the looks (no explicit license header in individual files) I doubt it
was an explicit decision to exclude GPLv3.  I'll try contact him.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


