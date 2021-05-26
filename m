Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1llp0k-0004AG-JD
	for mharc-grub-devel@gnu.org; Wed, 26 May 2021 04:35:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48012)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tsoome@me.com>) id 1llp0a-00049w-QJ
 for grub-devel@gnu.org; Wed, 26 May 2021 04:35:22 -0400
Received: from pv50p00im-ztbu10011701.me.com ([17.58.6.53]:46317)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tsoome@me.com>) id 1llp0X-0005lo-Mr
 for grub-devel@gnu.org; Wed, 26 May 2021 04:35:20 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=me.com; s=1a1hai;
 t=1622018115; bh=78mliWJZr39pQ8Wi0NgkJwcE+5frIWjpSQ1sPv+EhL8=;
 h=From:Content-Type:Mime-Version:Subject:Date:To:Message-Id;
 b=TxK628vNMfUNYhynie/RSr+gCX1jSSYQTI2UyiyWUn3UTk28pIXEnTlmMQMOJ6mrD
 LEiZx5vmlNmrCoaosXKdC0YLPmLv5lN4cyrEcWlvhbK9w+FXAW/DW706PzJk2JcFbp
 xGvbDG1e1sIWg52l+I8NSNeYDd3fseWXca9EWDEH2rjV3PLy+L6umBRk5sG2O/L8k1
 8HvTREbBjCKqhKPgblh63lTZ+U627++oL63p9FhRZppnWrAEWDpM8Xeta3Q1UUr7sn
 3kwMDVFEVoh4mEi7JfvSQDTrGs5LP6hjxgJTQlgtiMd2/fbxzQUi3/RvL1F/Tq5W/Y
 Xmz6f5O80Vm/g==
Received: from smtpclient.apple (148-52-235-80.sta.estpak.ee [80.235.52.148])
 by pv50p00im-ztbu10011701.me.com (Postfix) with ESMTPSA id
 A630F8A03C0
 for <grub-devel@gnu.org>; Wed, 26 May 2021 08:35:14 +0000 (UTC)
From: Toomas Soome <tsoome@me.com>
Content-Type: multipart/alternative;
 boundary="Apple-Mail=_364EE8EC-62EF-4542-82AA-ADEE2648A6BB"
Mime-Version: 1.0 (Mac OS X Mail 14.0 \(3654.100.0.2.22\))
Subject: Re: RFC: A partition for grubenv, etc.
Date: Wed, 26 May 2021 11:35:12 +0300
References: <CAJCQCtRkJ+LJB2CMg=meqn4jsV08wWPwf26DtBFAvOFcGYfH5A@mail.gmail.com>
 <YK4Bst18C/1cWsWJ@0xbeefdead.lan>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <YK4Bst18C/1cWsWJ@0xbeefdead.lan>
Message-Id: <9D31535E-2889-44BD-B6A9-F6E50E05B55E@me.com>
X-Mailer: Apple Mail (2.3654.100.0.2.22)
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.391, 18.0.761
 definitions=2021-05-26_06:2021-05-25,
 2021-05-26 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1011 mlxscore=0
 mlxlogscore=999 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.0.1-2009150000 definitions=main-2105260056
Received-SPF: pass client-ip=17.58.6.53; envelope-from=tsoome@me.com;
 helo=pv50p00im-ztbu10011701.me.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Wed, 26 May 2021 08:35:22 -0000


--Apple-Mail=_364EE8EC-62EF-4542-82AA-ADEE2648A6BB
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8



> On 26. May 2021, at 11:07, Konrad Rzeszutek Wilk =
<konrad.wilk@oracle.com> wrote:
>=20
> On Tue, May 25, 2021 at 04:58:23PM -0600, Chris Murphy wrote:
>> Hi,
>>=20
>> It's not possible for GRUB pre-boot environment to write to grubenv
>> when it's on Btrfs, ZFS, LVM, mdadm raid, or LUKS. Also, at least XFS
>> upstream is super skeptical of anything except kernel code making any
>> kind of modification inside the file system region, and I suspect =
it's
>> the same concern with ext4 developers too. While there are file =
system
>> specific locations for bootloader usage, they're all different and
>> quite small. XFS has none. ext4 has 512 bytes. Btrfs has maybe 1 or 2
>> MiB, ZFS (?), mdadm (?) and LVM (?).
>=20
> Aren't most distro setups using EFI which in effect means GRUB has to
> deal most of the time with FAT32 file system? Does that work?


Also OpenZFS does have space and API to access area called =
=E2=80=9Cbootenv=E2=80=9D. Data is stored there in nvlist structures, =
there is userland library (libzfsbootenv). =46rom boot loader point of =
view, zfs module already does have ability to read nvlist packed data, =
to implement ability to read this data is not that hard. Updates are a =
bit harder because nvlist encoding needs to be implemented too.

wrapping this as storage based backend callbacks and implementing =
generic front end is a nice excercise;)

rgds,
toomas

>=20
>>=20
>> Proposal: A new partition type for MBR and GPT, functionally a
>> replacement for the BIOS Boot partition, but it would be a partition
>> owned by the bootloader for whatever it wants to use it for. It'd be
>> up to the bootloader to figure out how to segment it for bootloader
>> and environmental portions. We definitely need both MBR and GPT
>> partition types, it should be a partition exclusively reserved for =
the
>> bootloader. This effectively deprecates the use of the MBR gap, and
>> BIOS Boot partition types, and further it deprecates the use of file
>> systems (all of them, for consistency sake) for the use of grubenv.
>>=20
>> Variation: Keep BIOS Boot and repurpose it to include grubenv, while
>> also specifying an MBR type code for its equivalent.
>>=20
>>=20
>> Use case: For example, Fedora has a "hidden grub menu" feature where
>> by a variable in grubenv is reset (written to) by grub pre-boot. And
>> then a systemd unit changes that variable to indicate a successful
>> boot once some time and/or tests have been met. If grubenv indicates
>> successful boot, the next boot's grub menu is hidden. If it wasn't
>> successful the next boot's grub menu is displayed. It's only possible
>> to achieve this with some reliable bidirectional way of communicating
>> between the preboot and booted environments, which is the point of
>> grubenv, but it can't work much of the time due to the above
>> limitations.
>>=20
>> --=20
>> Chris Murphy
>>=20
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--Apple-Mail=_364EE8EC-62EF-4542-82AA-ADEE2648A6BB
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=utf-8

<html><head><meta http-equiv=3D"Content-Type" content=3D"text/html; =
charset=3Dutf-8"></head><body style=3D"word-wrap: break-word; =
-webkit-nbsp-mode: space; line-break: after-white-space;" class=3D""><br =
class=3D""><div><br class=3D""><blockquote type=3D"cite" class=3D""><div =
class=3D"">On 26. May 2021, at 11:07, Konrad Rzeszutek Wilk &lt;<a =
href=3D"mailto:konrad.wilk@oracle.com" =
class=3D"">konrad.wilk@oracle.com</a>&gt; wrote:</div><br =
class=3D"Apple-interchange-newline"><div class=3D""><div class=3D"">On =
Tue, May 25, 2021 at 04:58:23PM -0600, Chris Murphy wrote:<br =
class=3D""><blockquote type=3D"cite" class=3D"">Hi,<br class=3D""><br =
class=3D"">It's not possible for GRUB pre-boot environment to write to =
grubenv<br class=3D"">when it's on Btrfs, ZFS, LVM, mdadm raid, or LUKS. =
Also, at least XFS<br class=3D"">upstream is super skeptical of anything =
except kernel code making any<br class=3D"">kind of modification inside =
the file system region, and I suspect it's<br class=3D"">the same =
concern with ext4 developers too. While there are file system<br =
class=3D"">specific locations for bootloader usage, they're all =
different and<br class=3D"">quite small. XFS has none. ext4 has 512 =
bytes. Btrfs has maybe 1 or 2<br class=3D"">MiB, ZFS (?), mdadm (?) and =
LVM (?).<br class=3D""></blockquote><br class=3D"">Aren't most distro =
setups using EFI which in effect means GRUB has to<br class=3D"">deal =
most of the time with FAT32 file system? Does that work?<br =
class=3D""></div></div></blockquote><div><br class=3D""></div><div><br =
class=3D""></div><div>Also OpenZFS does have space and API to access =
area called =E2=80=9Cbootenv=E2=80=9D. Data is stored there in nvlist =
structures, there is userland library (<span style=3D"font-family: Hack; =
background-color: rgb(255, 255, 255);" class=3D"">libzfsbootenv). =46rom =
boot loader point of view, zfs module already does have ability to read =
nvlist packed data, to implement ability to read this data is not that =
hard. Updates are a bit harder because nvlist encoding needs to be =
implemented too.</span></div><div><span style=3D"font-family: Hack; =
background-color: rgb(255, 255, 255);" class=3D""><br =
class=3D""></span></div><div><font face=3D"Hack" class=3D""><span =
style=3D"background-color: rgb(255, 255, 255);" class=3D"">wrapping this =
as storage based backend callbacks and implementing generic front end is =
a nice excercise;)</span></font></div><div><font face=3D"Hack" =
class=3D""><span style=3D"background-color: rgb(255, 255, 255);" =
class=3D""><br class=3D""></span></font></div><div><font face=3D"Hack" =
class=3D""><span style=3D"background-color: rgb(255, 255, 255);" =
class=3D"">rgds,</span></font></div><div><font face=3D"Hack" =
class=3D""><span style=3D"background-color: rgb(255, 255, 255);" =
class=3D"">toomas</span></font></div><br class=3D""><blockquote =
type=3D"cite" class=3D""><div class=3D""><div class=3D""><br =
class=3D""><blockquote type=3D"cite" class=3D""><br class=3D"">Proposal: =
A new partition type for MBR and GPT, functionally a<br =
class=3D"">replacement for the BIOS Boot partition, but it would be a =
partition<br class=3D"">owned by the bootloader for whatever it wants to =
use it for. It'd be<br class=3D"">up to the bootloader to figure out how =
to segment it for bootloader<br class=3D"">and environmental portions. =
We definitely need both MBR and GPT<br class=3D"">partition types, it =
should be a partition exclusively reserved for the<br =
class=3D"">bootloader. This effectively deprecates the use of the MBR =
gap, and<br class=3D"">BIOS Boot partition types, and further it =
deprecates the use of file<br class=3D"">systems (all of them, for =
consistency sake) for the use of grubenv.<br class=3D""><br =
class=3D"">Variation: Keep BIOS Boot and repurpose it to include =
grubenv, while<br class=3D"">also specifying an MBR type code for its =
equivalent.<br class=3D""><br class=3D""><br class=3D"">Use case: For =
example, Fedora has a "hidden grub menu" feature where<br class=3D"">by =
a variable in grubenv is reset (written to) by grub pre-boot. And<br =
class=3D"">then a systemd unit changes that variable to indicate a =
successful<br class=3D"">boot once some time and/or tests have been met. =
If grubenv indicates<br class=3D"">successful boot, the next boot's grub =
menu is hidden. If it wasn't<br class=3D"">successful the next boot's =
grub menu is displayed. It's only possible<br class=3D"">to achieve this =
with some reliable bidirectional way of communicating<br =
class=3D"">between the preboot and booted environments, which is the =
point of<br class=3D"">grubenv, but it can't work much of the time due =
to the above<br class=3D"">limitations.<br class=3D""><br class=3D"">-- =
<br class=3D"">Chris Murphy<br class=3D""><br =
class=3D"">_______________________________________________<br =
class=3D"">Grub-devel mailing list<br class=3D""><a =
href=3D"mailto:Grub-devel@gnu.org" class=3D"">Grub-devel@gnu.org</a><br =
class=3D"">https://lists.gnu.org/mailman/listinfo/grub-devel<br =
class=3D""></blockquote><br =
class=3D"">_______________________________________________<br =
class=3D"">Grub-devel mailing list<br class=3D""><a =
href=3D"mailto:Grub-devel@gnu.org" class=3D"">Grub-devel@gnu.org</a><br =
class=3D"">https://lists.gnu.org/mailman/listinfo/grub-devel<br =
class=3D""></div></div></blockquote></div><br class=3D""></body></html>=

--Apple-Mail=_364EE8EC-62EF-4542-82AA-ADEE2648A6BB--

