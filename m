Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nSiz8-0004NP-Qw
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2022 12:23:26 -0500
Received: from eggs.gnu.org ([209.51.188.92]:55766)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tsoome@me.com>) id 1nSiz7-0004KH-1N
 for grub-devel@gnu.org; Fri, 11 Mar 2022 12:23:25 -0500
Received: from pv50p00im-tydg10011801.me.com ([17.58.6.52]:48226)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tsoome@me.com>) id 1nSiz4-0000pv-3O
 for grub-devel@gnu.org; Fri, 11 Mar 2022 12:23:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=me.com; s=1a1hai;
 t=1647019396; bh=eiYtXzdoM+uK9sJkqe4L/S34YOpYRskaDfZJ14LzB+g=;
 h=Content-Type:From:Mime-Version:Subject:Date:Message-Id:To;
 b=S8QDbrSW2UtSU9h+FfocBrdIQ642MxUOoyRupIn1yUXTYg6BVMupPcsN831l8NG1e
 Nm5xSFpuanmK21P+PczeqNxtAnDLJwB0WFN5TbH9jOYpHfK8IVgSDAQByKA1uhNJ1N
 XaJ63ntJKEY3AMHP7pPosG4Z+e0zknlAkGeFf0iKIDYciGex1qOQxCMClFRgW24/Yd
 CcOGsYsO8hm7Uz5aoGnofw2n2L9IJ3KYRtJ5Nt44Fmt4uHpGTaycyuBAmDfis+cVjg
 TeAaE+cLBMpRAteo5Y5YGvd44ZF90JIma8ZjiCt68S97ykMCfAMvWgjZ8PTVhXpLH4
 //BBhcQLYTIKg==
Received: from smtpclient.apple (pv50p00im-dlb-asmtp-mailmevip.me.com
 [17.56.9.10])
 by pv50p00im-tydg10011801.me.com (Postfix) with ESMTPSA id 6587E80057B;
 Fri, 11 Mar 2022 17:23:15 +0000 (UTC)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Toomas Soome <tsoome@me.com>
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH 3/6] commands/i386/pc/sendkey: Fix "writing 1 byte into a
 region of size 0" build error
Date: Fri, 11 Mar 2022 19:23:12 +0200
Message-Id: <1330B5B7-6119-4144-9711-42F95862202B@me.com>
References: <20220311110916.7c3e123b@crass-HP-ZBook-15-G2>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, rharwood@redhat.com
In-Reply-To: <20220311110916.7c3e123b@crass-HP-ZBook-15-G2>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: iPhone Mail (19D52)
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.425, 18.0.816
 definitions=2022-03-11_06:2022-03-11,
 2022-03-11 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1011 mlxscore=0
 mlxlogscore=999 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.0.1-2009150000 definitions=main-2203110086
Received-SPF: pass client-ip=17.58.6.52; envelope-from=tsoome@me.com;
 helo=pv50p00im-tydg10011801.me.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-List-Received-Date: Fri, 11 Mar 2022 17:23:25 -0000



> On 11. Mar 2022, at 19:10, Glenn Washburn <development@efficientek.com> wr=
ote:
>=20
> =EF=BB=BFOn Fri, 11 Mar 2022 00:35:57 +0100
> Daniel Kiper <daniel.kiper@oracle.com> wrote:
>=20
>> Latest GCC may complain in that way:
>>=20
>>  commands/i386/pc/sendkey.c: In function =E2=80=98grub_sendkey_postboot=E2=
=80=99:
>>  commands/i386/pc/sendkey.c:223:21: error: writing 1 byte into a region o=
f size 0 [-Werror=3Dstringop-overflow=3D]
>>    223 |   *((char *) 0x41a) =3D 0x1e;
>>        |   ~~~~~~~~~~~~~~~~~~^~~~~~
>=20
> I'm curious why I'm not seeing this. It looks like the target was
> i386-pc, correct? I'm guessing this is on GCC11. What compiler are you
> using? Any extra CFLAGS? Anything else I might need to reproduce?
>=20
> Glenn

gcc 11 can report those, I have used workaround of assigning address to vari=
able.  It is interesting that volatile qualifier can pacify it too.

Rgds,
Toomas
>=20
>>=20
>> The volatile keyword addition helps and additionally assures us the
>> compiler will not optimize out fixed assignments.
>>=20
>> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
>> ---
>> grub-core/commands/i386/pc/sendkey.c | 8 ++++----
>> 1 file changed, 4 insertions(+), 4 deletions(-)
>>=20
>> diff --git a/grub-core/commands/i386/pc/sendkey.c b/grub-core/commands/i3=
86/pc/sendkey.c
>> index 26d9acd3d..ab4bca9e9 100644
>> --- a/grub-core/commands/i386/pc/sendkey.c
>> +++ b/grub-core/commands/i386/pc/sendkey.c
>> @@ -220,8 +220,8 @@ grub_sendkey_postboot (void)
>>=20
>>   *flags =3D oldflags;
>>=20
>> -  *((char *) 0x41a) =3D 0x1e;
>> -  *((char *) 0x41c) =3D 0x1e;
>> +  *((volatile char *) 0x41a) =3D 0x1e;
>> +  *((volatile char *) 0x41c) =3D 0x1e;
>>=20
>>   return GRUB_ERR_NONE;
>> }
>> @@ -236,8 +236,8 @@ grub_sendkey_preboot (int noret __attribute__ ((unuse=
d)))
>>   oldflags =3D *flags;
>>=20
>>   /* Set the sendkey.  */
>> -  *((char *) 0x41a) =3D 0x1e;
>> -  *((char *) 0x41c) =3D keylen + 0x1e;
>> +  *((volatile char *) 0x41a) =3D 0x1e;
>> +  *((volatile char *) 0x41c) =3D keylen + 0x1e;
>>   grub_memcpy ((char *) 0x41e, sendkey, 0x20);
>>=20
>>   /* Transform "any ctrl" to "right ctrl" flag.  */
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

