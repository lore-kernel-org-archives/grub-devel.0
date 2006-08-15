Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GCyFr-0002FN-EN
	for mharc-grub-devel@gnu.org; Tue, 15 Aug 2006 08:42:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GCyFo-0002Bd-WF
	for grub-devel@gnu.org; Tue, 15 Aug 2006 08:42:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GCyFn-00027x-8N
	for grub-devel@gnu.org; Tue, 15 Aug 2006 08:42:44 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GCyFm-00027l-RA
	for grub-devel@gnu.org; Tue, 15 Aug 2006 08:42:42 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GCyLo-00012Q-OT
	for grub-devel@gnu.org; Tue, 15 Aug 2006 08:48:57 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id F123E3C79B02D
	for <grub-devel@gnu.org>; Tue, 15 Aug 2006 16:50:13 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 4D1BA3C79AFEE
	for <grub-devel@gnu.org>; Tue, 15 Aug 2006 16:50:13 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 15 Aug 2006 14:42:39 +0200
User-Agent: KMail/1.8.2
References: <871wrjhrks.fsf@night.trouble.net>
In-Reply-To: <871wrjhrks.fsf@night.trouble.net>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200608151442.39891.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.451847, version=0.17.2
Subject: Re: Let core developers "vote" to accept patches.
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
X-List-Received-Date: Tue, 15 Aug 2006 12:42:45 -0000

On Tuesday 15 August 2006 00:37, Johan Rydberg wrote:
> In other projects that I've worked on, we've used a system where the
> core developers can either give a +1 or a -1 on a contributed patch.
> If a patch receives two +1's or more, it is accepted (if there are no
> -1's) and committed by one of the developers.

You can vote for a patch, but I'm not planning to apply "majority rule" to 
GRUB. As you can see in various countries, majority-based decisions do not 
always work very well. I rather believe in aristocracy in software 
development.

Our rules are:

- When you are a committer and a patch is trivial enough, you can (and should) 
check in the patch by yourself.

- If not, you should ask others in grub-devel.

- I retain final words as the designer of GRUB 2. For some certain parts, I 
completely rely on other developers. For instance, Hollis would even precede 
me in PowerPC-specific changes.

- If a change is involved with political issues, official maintainers must 
approve or disapprove. This is required for the GNU Project.

Our way is mostly trust-based, and authority-based for important decisions. I 
do not think this way is working badly.

Okuji


