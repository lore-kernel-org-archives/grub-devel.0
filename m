Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iWbht-0002E8-Mr
	for mharc-grub-devel@gnu.org; Mon, 18 Nov 2019 02:44:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:45333)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <mpartap@gmx.net>) id 1iWbhq-0002Ds-6f
 for grub-devel@gnu.org; Mon, 18 Nov 2019 02:44:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <mpartap@gmx.net>) id 1iWbhn-0002aC-UV
 for grub-devel@gnu.org; Mon, 18 Nov 2019 02:44:17 -0500
Received: from mout.gmx.net ([212.227.15.19]:42063)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <mpartap@gmx.net>) id 1iWbhn-0002ZR-7o
 for grub-devel@gnu.org; Mon, 18 Nov 2019 02:44:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1574063052;
 bh=Y8tw/ba7c3aZPaT7M0XxV+UweRg5qu270sxwdEp1rSw=;
 h=X-UI-Sender-Class:To:References:Subject:Cc:From:Date;
 b=hSBBZLO3syd5nEr6YRG6A4qrsLGvamji6q5dimkpNAKVAFS3PJv7jo0mYzK6+CBlJ
 rCTzLYW3Btz3pHNPNGyTXJLM4lj7SNHRJ8PuC0JFJ9thLnplKU3Uhk1Osy/8nyxZQE
 PZtQkkjQrywgAmAKka5hJoFc6lFtaYAWxLZWACUA=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.1.201] ([89.16.157.93]) by mail.gmx.com (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Mf0BM-1hunqb37hi-00gYPX; Mon, 18
 Nov 2019 08:44:12 +0100
To: phcoder@gmail.com
References: 
Subject: Re: workaround for MS Windows' insanity (ignores partition types /
 hidden flag since 2018)
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
From: Marcel Partap <mpartap@gmx.net>
Autocrypt: addr=mpartap@gmx.net; prefer-encrypt=mutual; keydata=
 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
Message-ID: <45a8636c-1265-f2dd-f6b1-c3a5a444b2d6@gmx.net>
Date: Mon, 18 Nov 2019 08:44:06 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.2.2
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:fc4X+u0mcnBZSEq8E3CTEGb5C25g15NVBSngE4ZNToIqN1h2kDs
 PXzkX5Knqv8bAItAVJpTW8p+AfwOoOAcON8YexwX73t0vpER3efMSJlznExsIGn915AqRdU
 HFORbla6vkkXJaCpzke/7000mRSQriRxv0ijYaWltNy1ZkdFtpKjByXXnXbUhUNaXkLtqEx
 3UjpCHcDifLJpm2Y/WV8Q==
X-UI-Out-Filterresults: notjunk:1;V03:K0:qtkwJytoJZE=:n86EF1ddIRY758mIbLSiDx
 uxnJzKOfhtA25a8opN6PW8TEdPDlAiERQE0WSokkNftPxxopM0cu6GYW8qhQxJVaBAOmVEOJa
 2AbgRMxKKgI6YsKBubbTWHBk1NdSg/K9PacVIGdGKihmbTqS2qCoUjEjqtvIroEJCTCCpdtvT
 0iaA+U+sJejSaeqQ1hK5u4shpFI4RxF0vINvBSi18icVnKcwD6FJ65LATiMCp1qeehArw1aPL
 CYRG/plkb6O/iJpbZjS5tGqeHGxMCdKTHQb7k0CaPZD3R27Rhz1/WJDre1SpHG90CD9399Kvl
 vhXsMdO0dQ3IBLBcsu07atnO9EIguUb52I559g3HFfWhDxPDD+uGoG0XJP1PABEIaITz3JKJs
 qDi9aD3i5TVEN2WbWXIsGhRgot4f309JHWCOQujy2xI7TRm7SGHBPE4M1FzeNamIdPdRdG3Fi
 Yk/IXnxSwz5F4Nb/bJRHQhd+h4Mc3FnTd8BRHAmgo52TQI2bZsY26KsVUGSysBOodeGpwz39X
 CQ3yRdYUyd4YNctM78XRiv0Qclg1QLtw67dvXl8HuRDNA+0Cn7UEVdSHw19jrq0bqUWnJGwLB
 BWZAdGsu6NBwHZNB1L37D+E19onzpx+xplIxrUs1nbY4C1NIU1cPggREZ5yh+yTuOxyI5S0oR
 jZao19wOn4LqZzPAu5/Iq1hu6q6iifnNSStiCF8fRKjcyzQfrgUk1dT3W/AzYY6xHWBv/R+8i
 aY/gi+BMNIv4dwI3pl/isXwpKukdxq3rXqSZS15szTe4MmWqYMWtYDWF356nPSLYm9zRhTpjo
 U+4ESb4lOyE3jNf0S4SFrMwM9Xs+9sqjXLK70Nk+KZwZpObueMc54Z2bGogUo/Tyl1Yfein88
 T19T8I7AKfolW00j8WtE5sCcmsJyapTMss/ugFomsaqT5DNvUvKZUJWiahjoUOMRNprOQcXYT
 W0u7zSzIkO8E4ToeTMUkm07oOILw+lnQfKpUU5slorTNTXe0ldjLFozvcHWRVNOQO52qvYdRo
 hIkoA65wVb12KqMxC2tkb6z3kiTq6OonWzV2K/Mv+y/6BvqaEmcQhfy9us69kXplg3PpD+6nk
 bjiehaeU8oxPkyr6H8CCd/8hnh+0E93rqAZIw/PwbbnlEaMdXxMXdVc7TlOduJuvYUuG64dkQ
 xOlK9+4Vm0qIkKR7xkvuwepw5uLyn2sN0wtWyhq4L34Eb9OkkJncJEG+NiBzMS6FlpIl+/nxX
 6AWouVWawhVq09W/+xfzHtmKUX5S3L9ptBlzNW5PntZx11U4dxuCEUedApw8=
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 212.227.15.19
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 18 Nov 2019 07:44:19 -0000

>> On Wed, 13 Nov 2019, 17:12 Marcel Partap, <address@hidden> wrote:
>> [=E2=80=A6] I propose to add a flag that overrides this code:
>>     >   static inline int
>>     >   grub_msdos_partition_is_empty (int type)
>>     >   {
>>     >     return (type =3D=3D GRUB_PC_PARTITION_TYPE_NONE);
>>     >   }
>>     to allow booting from partitions of type 0 empty/none.
>>
From my limited impact analysis (rg -pzLuuC50 partition_is_empty), the on=
ly change in behaviour would be grub not failing to boot from such a parti=
tion.
Other opinions on this?

> Type 0 means that entry is empty and changing this is to expose bunch of=
 garbage partition
Where would these come from? I never encountered a partition of type 0 in =
the wild.. No software seems to put partitions into the part table, then f=
lag them as empty.. which is why this should be a no-impact fix, especiall=
y when it is a grub config flag.

> and this is behavior followed by other consumers like Linux and BSD.
Yes of course the current behaviour is default because it is sane. But in =
a world where insane software still plays a dominating rule, sometimes con=
scious non-sane workarounds can be an apt kludge.

> However we can assist you in finding a better solution. Did you already =
consider alternative partition maps? I'd try msdos+gpt or msdos+BSD or msd=
os+sunpc.

Yes I tried with hybrid DOS/GPT partition scheme, no dice.

> Another workaround is to put some fake FAT structures that will end up a=
s showing as a FS. You can even put some explanation files there

That might be a way, but I would have no idea how to do that and it is som=
ewhat more complex to apply..

