Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KIvGJ-000340-Nn
	for mharc-grub-devel@gnu.org; Tue, 15 Jul 2008 20:52:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KIvGG-00032s-VC
	for grub-devel@gnu.org; Tue, 15 Jul 2008 20:52:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KIvGE-00030i-13
	for grub-devel@gnu.org; Tue, 15 Jul 2008 20:52:51 -0400
Received: from [199.232.76.173] (port=40725 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KIvGD-00030X-H2
	for grub-devel@gnu.org; Tue, 15 Jul 2008 20:52:49 -0400
Received: from main.gmane.org ([80.91.229.2]:33756 helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1KIvGC-0002vo-Sx
	for grub-devel@gnu.org; Tue, 15 Jul 2008 20:52:49 -0400
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1KIvG9-0004qe-2S
	for grub-devel@gnu.org; Wed, 16 Jul 2008 00:52:45 +0000
Received: from adsl-69-234-177-25.dsl.irvnca.pacbell.net ([69.234.177.25])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Wed, 16 Jul 2008 00:52:45 +0000
Received: from w41ter by adsl-69-234-177-25.dsl.irvnca.pacbell.net with local
	(Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Wed, 16 Jul 2008 00:52:45 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: walt <w41ter@gmail.com>
Date: Tue, 15 Jul 2008 17:52:36 -0700
Message-ID: <g5jgol$6fa$1@ger.gmane.org>
References: <200807130354.44386.okuji@enbug.org>	<200807152302.44888.okuji@enbug.org>
	<1216160633.8266.19.camel@dv> <200807160120.50566.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: adsl-69-234-177-25.dsl.irvnca.pacbell.net
User-Agent: Thunderbird/3.0a2pre (X11; 2008071505)
In-Reply-To: <200807160120.50566.okuji@enbug.org>
Sender: news <news@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: subversion repository structure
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
X-List-Received-Date: Wed, 16 Jul 2008 00:52:53 -0000

Yoshinori K. Okuji wrote:
> On Wednesday 16 July 2008 00:23:53 Pavel Roskin wrote:
>> Yes, that's my suggestion.  I understand that you may feel uneasy about
>> it, but I don't think we are going to do many releases from the legacy
>> branch, maybe one or none at all.
>>
>> It's OK to have stable and development branches.  grub-legacy is
>> essentially our stable branch, even though it didn't start as a branch.
>>
>> CVS is inherently asymmetric.  Certain things just don't work on
>> branches the way they work on trunk.  That's why it was reasonable to
>> avoid branches with CVS for anything but release preparation.
>>
>> Subversion is (more) symmetric.  It's possible to develop on any branch,
>> check the entire history of files, merge changes from other branches.
>> Separating trunk from other branches in the standard Subversion
>> repository layout is primarily to give comfort to CVS users, who are
>> used to having one trunk with a special status.
>>
>> We could have GRUB 2 under branches too and have no trunk.  But having
>> GRUB 2 as the trunk gives us the standard layout, which is a good thing.
>> In any case, I think it's better than any of the "two-headed" solutions.
>
> Hmm... I am very used to Subversion as well as CVS, but I myself always make a
> separation when two branches have no logical relationship (yes, both are in
> the same project, but have different code bases). Probably my way of thinking
> is to view directories as categories, while yours is ... I don't know how to
> call it.
>
> Please let me know others' opinions. I have difficulty in making a decision.

I was quite confused when I checked out the new svn sources because I got
more code than I want or need.  I want only the grub2 sources and not the
legacy grub, but I get them both anyway.

For example:

# ls -l ~/src/grub2
drwxr-xr-x  8 wa1ter users 4096 2008-07-15 17:33 grub  <--- I don't need this
drwxr-xr-x 24 wa1ter users 4096 2008-07-15 16:56 grub2

# grep savannah ~/src/grub2/.svn/entries
svn://svn.savannah.gnu.org/grub/trunk   <--- No mention of grub2?
svn://svn.savannah.gnu.org/grub

I got to this point after several attempts to fetch the grub2 sources,
and now I can't remember what I did to get this far.  I'm still confused!

At least there should be clear instructions somewhere telling me how to
get sources for grub2 *only*, yes/no?





