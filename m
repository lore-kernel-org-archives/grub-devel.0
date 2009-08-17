Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Md6ws-00062l-W2
	for mharc-grub-devel@gnu.org; Mon, 17 Aug 2009 14:28:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Md6wr-00061H-6H
	for grub-devel@gnu.org; Mon, 17 Aug 2009 14:28:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Md6wm-0005wI-70
	for grub-devel@gnu.org; Mon, 17 Aug 2009 14:28:48 -0400
Received: from [199.232.76.173] (port=60622 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Md6wl-0005w1-Vk
	for grub-devel@gnu.org; Mon, 17 Aug 2009 14:28:44 -0400
Received: from mail-bw0-f218.google.com ([209.85.218.218]:34864)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Md6wl-0005HH-Jw
	for grub-devel@gnu.org; Mon, 17 Aug 2009 14:28:43 -0400
Received: by bwz18 with SMTP id 18so2356786bwz.31
	for <grub-devel@gnu.org>; Mon, 17 Aug 2009 11:28:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=I3q9p4j34hBzPm4ujH4vP4nHB+zCNIxZLh58uwI7KuU=;
	b=dSjQHJFkNdPZgH6j/0gpdDUE2km3ZGjtglv97MjdZAW0BFUMviShROtZxp1G8lo8c0
	GW+aGhy8ZsvveM1Q11pp6yoqEhZrCHXaX5Qmc94GJjRsXx7Uwl5tQgDgy/TA8DTYUJtj
	61O51ZohesitmDNjPuWtoUyR6s6q3mXFge2YQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=o6SZGfxtFWgrPNpt8/GldDvz2TmVw7PcdmCiny9aDYDXp+G4NntDWVXuA38y7tGmgC
	pCT2JVjZ2Yht3/vggIvphyWDJSBAfetVLAfQylKejhfnG9jYXCZRlnpnAmu7ccLx4UUN
	Mr0p3bFxnOONNiLLsnxloHTSY/M/JcCUiXI8I=
MIME-Version: 1.0
Received: by 10.204.3.10 with SMTP id 10mr2931001bkl.196.1250533722032; Mon, 
	17 Aug 2009 11:28:42 -0700 (PDT)
In-Reply-To: <200908171821.40623.michael@gorven.za.net>
References: <200908171751.57668.michael@gorven.za.net>
	<d7ead6de0908170907y19fd084cr81b3a1b02f12316d@mail.gmail.com>
	<200908171821.40623.michael@gorven.za.net>
Date: Mon, 17 Aug 2009 20:28:41 +0200
Message-ID: <d7ead6de0908171128p2f8838d6h61c22ffd41ad744f@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Crypto Review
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
X-List-Received-Date: Mon, 17 Aug 2009 18:28:49 -0000

On Mon, Aug 17, 2009 at 6:21 PM, Michael Gorven<michael@gorven.za.net> wrote:
> On Monday 17 August 2009 18:07:07 Vladimir 'phcoder' Serbinenko wrote:
>> Diff would be nice. Because not all developpers (including me) are
>> familiar with bzr and it would take time for me to find out how to
>> request specifically the patch I want to review. Additionally not
>> posting diff makes inline reply impossible. It's fine to ask people to
>> test your bzr but for review patch is prefered.
>
> I attached diffs for three of the modules, since comments on the cipher/hash
> interface and style will affect all the modules and so I didn't see much
> point in reviewing all of them right now.
I agree. Just when I first read your mail I was under impression you
attached no patches and only then I noticed attached files. Sorry for
that
> If you'd like a diff of everything
> I can do that though.
>
> Michael
>
> --
> http://michael.gorven.za.net
> PGP Key ID 1E016BE8
> S/MIME Key ID AAF09E0E
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


