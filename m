Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZsWEp-0003z0-0I
	for mharc-grub-devel@gnu.org; Sat, 31 Oct 2015 09:30:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34627)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kaz@kylheku.com>) id 1ZsHUY-0002W8-43
	for grub-devel@gnu.org; Fri, 30 Oct 2015 17:45:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kaz@kylheku.com>) id 1ZsHUS-00043h-U5
	for grub-devel@gnu.org; Fri, 30 Oct 2015 17:45:45 -0400
Received: from smtp-out-no.shaw.ca ([64.59.134.12]:52693)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kaz@kylheku.com>)
	id 1ZsHUS-000421-Gl; Fri, 30 Oct 2015 17:45:40 -0400
Received: from kylheku.com ([24.85.175.81]) by shaw.ca with SMTP
	id sHUDZeCrNT2vosHUEZ9BSF; Fri, 30 Oct 2015 15:45:27 -0600
X-Authority-Analysis: v=2.1 cv=NrEbCZpJ c=1 sm=1 tr=0
	a=WiYoHcCliNeVponEdG0Ckg==:117 a=WiYoHcCliNeVponEdG0Ckg==:17
	a=2KUf1mbJAAAA:8
	a=IkcTkHD0fZMA:10 a=SMorJkV_YP8A:10 a=5lJygRwiOn0A:10
	a=X9NiZ6c7jFUXzRrVG30A:9 a=QEXdDO2ut3YA:10
Received: from www-data by kylheku.com with local (Exim 4.72)
	(envelope-from <kaz@kylheku.com>)
	id 1ZsHUC-0006IM-7u; Fri, 30 Oct 2015 14:45:24 -0700
To: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Subject: Re: [Savannah-users] Anonymous commit (empty Author and Committer)
X-PHP-Originating-Script: 501:rcmail.php
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: quoted-printable
Date: Fri, 30 Oct 2015 14:45:24 -0700
From: Kaz Kylheku <kaz@kylheku.com>
In-Reply-To: <20151030205955.GC21923@csclub.uwaterloo.ca>
References: <56337DF8.5050802@gmail.com> <5633CDCD.10004@gmail.com>
	<5633CE60.8060907@gmail.com> <5633D0C7.2020709@gmail.com>
	<20151030205955.GC21923@csclub.uwaterloo.ca>
Message-ID: <0eb2d04aed9a93b38867292bfa6c55f6@mail.kylheku.com>
X-Sender: kaz@kylheku.com
User-Agent: Roundcube Webmail/0.9.2
X-CMAE-Envelope: MS4wfKr3lT8qHTRa8DeDH3Nmf1nI+NiS08VbnrCmYBPawpVNj0Fnn1JjdiSQkVoKSfwrazmDHmqFwMkoN1rp55CjAue6ijPT1gUtsHYNcnK67jb5SUIiMb9mywmo20isaA1Yp9MkteYirfgI7dn4ilstVB+6bRu0jrKF+HZEgtGqlEGvxonbMUQDJvWltATleCKCnYloXJXn6bXKPLbOPKuGR+CM3FbzjllapsR3qDJED0wgQ8TeUIzMbo3x9mCoXq2H0OjV0ZuMgqWg1bViZUFpY5eQGMZcopvKaInvmSrFwWHxoBDE5q5VIb01Oij3A9JqQIUIU0foCOcDjSHsshQMFXc=
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 64.59.134.12
X-Mailman-Approved-At: Sat, 31 Oct 2015 09:30:28 -0400
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	savannah-users-bounces+kaz=kylheku.com@gnu.org,
	git@vger.kernel.org, savannah-users@gnu.org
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
X-List-Received-Date: Fri, 30 Oct 2015 21:45:47 -0000

On 30.10.2015 13:59, Lennart Sorensen wrote:
>> I don't have non-fast-forward rights. Does someone from savannah-users
>> have them? Could he just delete this commit?
>=20
> If you do that, then anyone that already did a pull after it went in
> will have a broken tree.  Rather annoying.

Nope. They will have a git in which that commit looks like their own
local work. *Someone* will inadvertently do a "git push" to blast out
their changes based on that deleted commit, thereby causing it to
reappear.

:)

