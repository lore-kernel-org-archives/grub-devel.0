Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aePRj-0001CF-KP
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2016 10:57:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41196)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jgross@suse.com>) id 1aePRh-0001Bn-1D
	for grub-devel@gnu.org; Fri, 11 Mar 2016 10:57:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jgross@suse.com>) id 1aePRd-0000MR-Ld
	for grub-devel@gnu.org; Fri, 11 Mar 2016 10:57:44 -0500
Received: from mx2.suse.de ([195.135.220.15]:46552)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jgross@suse.com>) id 1aePRd-0000MC-Em
	for grub-devel@gnu.org; Fri, 11 Mar 2016 10:57:41 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay1.suse.de (charybdis-ext.suse.de [195.135.220.254])
	by mx2.suse.de (Postfix) with ESMTP id C1576ABEE;
	Fri, 11 Mar 2016 15:57:38 +0000 (UTC)
Subject: Re: Bugs and tasks for 2.02[~rc1]
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
	Daniel Kiper <daniel.kiper@oracle.com>
References: <56D84E75.8000405@suse.com>
	<20160309105243.GM3500@olila.local.net-space.pl>
	<CAEaD8JNjQkBObD4Nk39=M6=oFYc=wusW4F1nqYrxaCLHK0hD9Q@mail.gmail.com>
From: Juergen Gross <jgross@suse.com>
Message-ID: <56E2EAF2.5080700@suse.com>
Date: Fri, 11 Mar 2016 16:57:38 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.6.0
MIME-Version: 1.0
In-Reply-To: <CAEaD8JNjQkBObD4Nk39=M6=oFYc=wusW4F1nqYrxaCLHK0hD9Q@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic]
X-Received-From: 195.135.220.15
Cc: "arvidjaar@gmail.com" <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 11 Mar 2016 15:57:46 -0000

On 11/03/16 16:47, Vladimir 'phcoder' Serbinenko wrote:
> 
> 
> On Wednesday, March 9, 2016, Daniel Kiper <daniel.kiper@oracle.com
> <mailto:daniel.kiper@oracle.com>> wrote:
> 
>     On Thu, Mar 03, 2016 at 03:47:17PM +0100, Juergen Gross wrote:
>     > Hi Vladimir,
>     >
>     > would it be possible to get "grub-xen: support booting huge
>     pv-domains"
>     > (http://lists.gnu.org/archive/html/grub-devel/2016-03/msg00071.html)
>     > patch series into grub2 2.02?
> 
>     Andrei, Vladimir, what do you think about that?
> 
> Can you help us estimate the impact of those changes? What is the
> current limit and what is the new limit? How common are the
> configurations between old and new limit? 

The old limit was 512GB memory size for a pv-domain.

The new limit is, hmm, much much larger. Don't know. More than any
hardware today is capable to handle.

We at SUSE already have customers asking for domains in the TB range.


Juergen

