Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o6uGJ-0002I0-0w
	for mharc-grub-devel@gnu.org; Thu, 30 Jun 2022 09:31:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44326)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1o6uGH-0002EL-JH
 for grub-devel@gnu.org; Thu, 30 Jun 2022 09:31:13 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:45530)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1o6uGG-0007qY-3i
 for grub-devel@gnu.org; Thu, 30 Jun 2022 09:31:13 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59252 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2149195AbiF3NZu (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 30 Jun 2022 15:25:50 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 30 Jun 2022 15:25:42 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Erwan Velu <erwanaliasr1@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB 2.12 release, etc.
Message-ID: <20220630132542.polrpvzy4ejvwzwp@tomti.i.net-space.pl>
References: <20220610172058.6qqt4mkgktg5zlan@tomti.i.net-space.pl>
 <CAL2Jzuxc=2vE6sKcbeEBquxxc7erQ6K2OX1P=+DdC3zR59XcXQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAL2Jzuxc=2vE6sKcbeEBquxxc7erQ6K2OX1P=+DdC3zR59XcXQ@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 30 Jun 2022 13:31:13 -0000

Hey,

On Wed, Jun 15, 2022 at 01:38:40PM +0200, Erwan Velu wrote:
> Le ven. 10 juin 2022 à 19:21, Daniel Kiper <daniel.kiper@oracle.com> a écrit :
>      Hi,
>
>      {...}
>      I am not going to release any of earlier released versions with
>      recent
>      security fixes on top of them. Though if somebody wants to step up
>      and
>      prepare them I am happy to create relevant branch in the GRUB git
>      repository.
>
> Daniel,
> Can you list the tasks and time required to perform such point release for Grub
> ?

Just prepare patches which should be added on top of 2.06, bump the
version to 2.06.1 and send a bundle for review to the grub-devel. When
everybody is OK with it I will create new branch, tag and do release as
usual. Please do not expect I will do extensive testing except usual
build tests.

Daniel

