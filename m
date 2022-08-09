Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oLWho-00020a-8K
	for mharc-grub-devel@gnu.org; Tue, 09 Aug 2022 17:24:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40426)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brutser@perso.be>) id 1oLWhh-00020K-R9
 for grub-devel@gnu.org; Tue, 09 Aug 2022 17:23:57 -0400
Received: from msg-1.mailo.com ([213.182.54.11]:33504)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brutser@perso.be>) id 1oLWhf-0000bp-Oc
 for grub-devel@gnu.org; Tue, 09 Aug 2022 17:23:57 -0400
Received: by www.mailo.com with http webmail; Tue,  9 Aug 2022
 23:23:38 +0200 (CEST)
X-EA-Auth: fqK2vDRmVXT41LsSzP1hWG4461jVNbPjwngBE/kP36dFCSAbFJQYDdpSenVFb9sjiIhPb5vwJ89fVKJvl4RdzpvYEMLu2Bbn
From: brutser@perso.be
To: dkiper@net-space.pl,
 "Glenn Washburn" <development@efficientek.com>
Cc: grub-devel@gnu.org
Date: Tue,  9 Aug 2022 23:23:38 +0200 (CEST)
Subject: Re: [PATCH] cryptodisk: Support encrypted volumes using detached
 headers on a partition
X-Priority: 3
MIME-Version: 1.0
X-Mailer: COMS/EA22.05/r20220615
Message-ID: <ea-mime-62f2d05a-fdc-4b5d7923@www.mailo.com>
In-Reply-To: <20220809131759.hpv7dwly2qde47ko@tomti.i.net-space.pl>
Content-Type: multipart/alternative;
 boundary="----=_NextPart_001_62f2d05a_fdc_6365118"
Received-SPF: pass client-ip=213.182.54.11; envelope-from=brutser@perso.be;
 helo=msg-1.mailo.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, HTML_MESSAGE=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 09 Aug 2022 21:23:58 -0000

------=_NextPart_001_62f2d05a_fdc_6365118
Content-Type: text/plain;
 charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Daniel! No problem, I will do some more testing end of this week with di=
fferent setups.=20



Van: Daniel Kiper <dkiper@net-space.pl>
Aan: Glenn Washburn <development@efficientek.com>
Onderwerp: Re: [PATCH] cryptodisk: Support encrypted volumes using detache=
d headers on a partition
Datum: 09/08/2022 15:17:59 Europe/Paris
Cc: grub-devel@gnu.org;
=C2=A0=C2=A0=C2=A0brutser@perso.be

On Sun, Aug 07, 2022 at 12:18:52AM -0500, Glenn Washburn wrote:
> Update the read hook to take into account encrypted volumes on a partiti=
on.
> Grub disk read hooks supply an absolute sector number at which the read =
is
> started from. If the encrypted volume is in a partition, the sector numb=
er
> given to the read hook will be offset by the number of the sector at the
> start of the partition. The read hook then needs to subtract the partiti=
on
> start from the supplied sector to get the correct start sector for the r=
ead
> into the detached header file.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

brutser, may I add on your behalf:
Reported-by: brutser <brutser@perso.be>
Tested-by: brutser <brutser@perso.be>

Glenn, thank you for fixing this issue!

Daniel


------=_NextPart_001_62f2d05a_fdc_6365118
Content-Type: text/html;
 charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div>Hi Daniel! No problem, I will do some more testing end of this week wi=
th different setups. <br></div><br><br><blockquote type=3D"cite" style=3D"m=
argin:0 0 0 0.5em;border-left:1px #00f solid;padding-left:1em;">Van: Daniel=
 Kiper &lt;dkiper@net-space.pl&gt;<br>
Aan: Glenn Washburn &lt;development@efficientek.com&gt;<br>
Onderwerp: Re: [PATCH] cryptodisk: Support encrypted volumes using detache=
d headers on a partition<br>
Datum: 09/08/2022 15:17:59 Europe/Paris<br>
Cc: grub-devel@gnu.org;<br>
=C2=A0=C2=A0=C2=A0brutser@perso.be<br>
<br>
On Sun, Aug 07, 2022 at 12:18:52AM -0500, Glenn Washburn wrote:<br>
&gt; Update the read hook to take into account encrypted volumes on a part=
ition.<br>
&gt; Grub disk read hooks supply an absolute sector number at which the re=
ad is<br>
&gt; started from. If the encrypted volume is in a partition, the sector n=
umber<br>
&gt; given to the read hook will be offset by the number of the sector at =
the<br>
&gt; start of the partition. The read hook then needs to subtract the part=
ition<br>
&gt; start from the supplied sector to get the correct start sector for th=
e read<br>
&gt; into the detached header file.<br>
&gt;<br>
&gt; Signed-off-by: Glenn Washburn &lt;development@efficientek.com&gt;<br>=

<br>
Reviewed-by: Daniel Kiper &lt;daniel.kiper@oracle.com&gt;<br>
<br>
brutser, may I add on your behalf:<br>
  Reported-by: brutser &lt;brutser@perso.be&gt;<br>
  Tested-by: brutser &lt;brutser@perso.be&gt;<br>
<br>
Glenn, thank you for fixing this issue!<br>
<br>
Daniel<br></blockquote>

------=_NextPart_001_62f2d05a_fdc_6365118--



