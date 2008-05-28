Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K19O6-0003Jv-El
	for mharc-grub-devel@gnu.org; Tue, 27 May 2008 20:19:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K19O4-0003Hm-Bn
	for grub-devel@gnu.org; Tue, 27 May 2008 20:19:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K19O1-0003Dk-QN
	for grub-devel@gnu.org; Tue, 27 May 2008 20:19:27 -0400
Received: from [199.232.76.173] (port=39177 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K19O1-0003Db-NR
	for grub-devel@gnu.org; Tue, 27 May 2008 20:19:25 -0400
Received: from drak.ucw.cz ([212.71.128.78]:48371)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ebik@drak.ucw.cz>) id 1K19O1-00034s-F0
	for grub-devel@gnu.org; Tue, 27 May 2008 20:19:25 -0400
Received: from drak.ucw.cz (localhost [127.0.0.1])
	by drak.ucw.cz (Postfix) with ESMTP id 85BFD2B
	for <grub-devel@gnu.org>; Wed, 28 May 2008 02:19:24 +0200 (CEST)
Received: from prg1-v-8-38.static.adsl.vol.cz ([88.146.1.38])
	(SquirrelMail authenticated user ebik) by drak.ucw.cz with HTTP;
	Wed, 28 May 2008 02:19:24 +0200 (CEST)
Message-ID: <59806.88.146.1.38.1211933964.squirrel@drak.ucw.cz>
In-Reply-To: <1211924822.1372.25.camel@localhost>
References: <483c317b.0c1e640a.2bd9.7c7eSMTPIN_ADDED@mx.google.com>
	<1211924822.1372.25.camel@localhost>
Date: Wed, 28 May 2008 02:19:24 +0200 (CEST)
From: =?iso-8859-2?Q?Tom=E1=B9_Ebenlendr?= <ebik@drak.ucw.cz>
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.5.1
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-2
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Replacing the legacy 'map' command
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
X-List-Received-Date: Wed, 28 May 2008 00:19:28 -0000


Dne 27 Kv=ECten 2008, 23:47, Javier Mart=EDn napsal(a):
>>> For grub, i'd suggest
>>> map [olddrive newdrive] ... eg. map (hd1) (hd0) (hd0) (hd1)
> That was the syntax used in GRUB Legacy, it was successful and could be
> reused, but I'd prefer the "drivemap" command I suggested earlier, with
> options not just to map drives, but also to show the mappings and to re=
set
> them to the BIOS defaults. I'd still consider a "--automap" flag in the
> "chainloader" command quite useful, but I don't know how could
> this be set up, since there would be two modules involved: "chain" and =
the
> new "map" module. Chainloader would need to check whether the "map" mod=
ule
> is available and/or loaded ~_~

The cooperation between modules is not hard, but I think
map -first (hdx) will be more useful. Such command just swaps hd0 and hdx
drives. This also covers the scenarios when we chainload something else
than first sector of given partition.

And maybe we can also consider following syntax:
map -pos (hd2) (hd0) (hd4)
with meaning:
  hd0->hd1,
  hd1->nothing
  hd2->hd0,
  hd3 not touch,
  hd4->hd2
I.e. positional syntax, first argument is mapped to (hd0), second to (hd1=
),
  and so on.

This syntax will be sufficient most times and writing
  chainloader --automap (hd1,0)+1
is same as writing
  map -first (hd1)
  chainloader (hd1,0)+1
or
  setting grub root to (hd1,0)
  map -root
  chainloader +1

--=20
Tomas Ebenlendr
                            http://drak.ucw.cz/~ebik



