Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ff5VH-0004Xr-Lz
	for mharc-grub-devel@gnu.org; Mon, 16 Jul 2018 11:33:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58598)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1ff5VE-0004WZ-3B
	for grub-devel@gnu.org; Mon, 16 Jul 2018 11:33:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1ff5VA-0000Rc-TH
	for grub-devel@gnu.org; Mon, 16 Jul 2018 11:33:32 -0400
Received: from aserp2130.oracle.com ([141.146.126.79]:59832)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1ff5VA-0000OU-DZ
	for grub-devel@gnu.org; Mon, 16 Jul 2018 11:33:28 -0400
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w6GFXPgP091945; Mon, 16 Jul 2018 15:33:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=content-type :
	mime-version : subject : from : in-reply-to : date : cc :
	content-transfer-encoding : message-id : references : to;
	s=corp-2018-07-02; bh=nH+b0OhmDA7N1zajwGXbtD8TY5qOfoXjD3wFSPosTqg=;
	b=TnEpUyGndRZntoSdWC4f5fZTfktNYM7SdpXx4QPRihW3r3AUDUm07y70JsTS516ljKhT
	poYH3rumNn0sgVsmLkCaIILa8SiXljnLZyg0CY6TU6V5tLrVU1bhrt3JjdVCpy1uq3W3
	gwGotWX41EL6Nq81qtDGCUyt4ZfCUMQa7fWh97jrNupzGYrtta43PlAA938Y6yOnud7a
	E+fUTTjX7vPEvuxr0VjIcBHTQj5OfSCt/+CgCu93Xc+cL0wBKm9NLwLxgZv8azIn/bBL
	w7eZ0uD9BSwCxBOFk51/GoERQlsETO54iuKGNFQn4sVwYSniW0nr3LH+PmUXPBExCylm
	fg== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp2130.oracle.com with ESMTP id 2k7a3sw0c9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 16 Jul 2018 15:33:22 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w6GFXLgL024031
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Mon, 16 Jul 2018 15:33:22 GMT
Received: from abhmp0010.oracle.com (abhmp0010.oracle.com [141.146.116.16])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w6GFXLKu015766;
	Mon, 16 Jul 2018 15:33:21 GMT
Received: from [10.39.208.75] (/10.39.208.75)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 16 Jul 2018 08:33:21 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 10.3 \(3273\))
Subject: Re: [PATCH v2] ieee1275: obdisk driver
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <20180716135117.GF26572@olila.local.net-space.pl>
Date: Mon, 16 Jul 2018 09:33:17 -0600
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Daniel Kiper <daniel.kiper@oracle.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <0F674D8E-77C2-4208-8C50-1B5D0A0C4866@oracle.com>
References: <1527724522-32305-1-git-send-email-eric.snowberg@oracle.com>
	<20180615120218.GO20016@olila.local.net-space.pl>
	<3C2AB209-D05C-4C0C-B2D9-FF3C0AD7B2E7@oracle.com>
	<20180621165822.GA20016@olila.local.net-space.pl>
	<DAFA4C7F-FA35-476A-A670-D4B3CFC869BE@oracle.com>
	<20180716135117.GF26572@olila.local.net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3273)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8956
	signatures=668706
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1806210000 definitions=main-1807160181
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 141.146.126.79
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 16 Jul 2018 15:33:33 -0000


> On Jul 16, 2018, at 7:51 AM, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>=20
> Sorry for late reply but I was busy with other stuff.
>=20
> On Thu, Jun 21, 2018 at 01:46:46PM -0600, Eric Snowberg wrote:
>>> On Jun 21, 2018, at 10:58 AM, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>>> On Fri, Jun 15, 2018 at 09:58:56AM -0600, Eric Snowberg wrote:
>>>>> On Jun 15, 2018, at 6:02 AM, Daniel Kiper =
<daniel.kiper@oracle.com> wrote:
>>>>> On Wed, May 30, 2018 at 04:55:22PM -0700, Eric Snowberg wrote:
>=20
> [...]
>=20
>>>>>> +static char *
>>>>>> +replace_escaped_commas (char *src)
>>>>>> +{
>>>>>> +  char *iptr;
>>>>>> +
>>>>>> +  if (src =3D=3D NULL)
>>>>>> +    return NULL;
>>>>>> +  for (iptr =3D src; *iptr; )
>>>>>> +    {
>>>>>> +      if ((*iptr =3D=3D '\\') && (*(iptr + 1) =3D=3D ','))
>>>>>> +        {
>>>>>> +          *iptr++ =3D '_';
>>>>>> +          *iptr++ =3D '_';
>>>>>> +        }
>>>>>> +      iptr++;
>>>>>> +    }
>>>>>> +
>>>>>> +  return src;
>>>>>> +}
>>>>>> +
>>>>>> +static int
>>>>>> +count_commas (const char *src)
>>>>>> +{
>>>>>> +  int count =3D 0;
>>>>>> +
>>>>>> +  for ( ; *src; src++)
>>>>>> +    if (*src =3D=3D ',')
>>>>>> +      count++;
>>>>>> +
>>>>>> +  return count;
>>>>>> +}
>>>>>> +
>>>>>> +static void
>>>>>> +escape_commas (const char *src, char *dest)
>>>>>=20
>>>>> I am confused by this play with commas. Could explain somewhere
>>>>> where this commas are needed unescaped, escaped, replaced, etc.
>>>>> Could not we simplify this somehow?
>>>>=20
>>>> I=E2=80=99m open for recommendations.
>>>=20
>>> Great! However, I need more info which layer need what WRT ",=E2=80=9D=
,
>>=20
>> AFAIK all layers above expect it:
>> https://www.gnu.org/software/grub/manual/grub/grub.html#Device-syntax
>>=20
>> Everything above this driver expects it to be escaped.  Obviously =
when
>=20
> Do you mean from the command line?

This goes much further than the command line.  For example, it is built =
right into the disk driver.  Look at grub-core/kern/disk.c: 544=20

/* Return the location of the first ',', if any, which is not
   escaped by a '\'.  */
static const char *
find_part_sep (const char *name)
{
  const char *p =3D name;
  char c;

  while ((c =3D *p++) !=3D '\0')
    {
      if (c =3D=3D '\\' && *p =3D=3D ',')
        p++;
      else if (c =3D=3D ',')
        return p - 1;
    }
  return NULL;
}

When the obdisk driver discovers a disk, it must put the disk name in =
the proper format.  Otherwise when grub_disk_open takes place later on, =
the wrong disk name will eventually get sent back to the obdisk driver.


> If yes could you give an example with
> proper escaping?
>=20
>> the driver talks to the actual hardware these devices can not have =
the
>> escaped names.
>=20
> OK but this is not clear. So, please add a comment explaining it in
> the code somewhere.

Ok

>=20
>>> how often this conversions must be done, why you have chosen that
>>> solution, etc. Then I will try to optimize solution a bit.
>>=20
>> Under normal circumstances it only takes place once per disk as they
>> are enumerated.   All disks are cached within this driver so it =
should
>> not happen often.  That is why I store both versions so I don=E2=80=99t=
 have
>> to go back and forth.  Look at the current driver ofdisk.  It has a
>> function called compute_dev_path which does this conversion on every
>> single open (grub_ofdisk_open).  That does not happen with this new
>> driver.  IMHO this is a much more optimized solution than the current
>> driver.
>=20
> Then OK. However, this have to be explained somewhere in the code.
> Additionally, I think that proper variable naming would help too,
> e.g. name and name_esc. And I would do this:
>  - s/decode_grub_devname/unescape_grub_devnam/,
>  - s/encode_grub_devname/escape_grub_devname/,

>  - extract unscaping code to the unescape_commas() function;
>    even if it is called once; just for the completeness.

Ok

>=20
> What is replace_escaped_commas()? Why do we need that function?

It is a convenience function for the end-user, so they can access a disk =
without having to understand all this escaping when they want to use one =
thru the shell.


