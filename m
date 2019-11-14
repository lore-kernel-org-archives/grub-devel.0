Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iVCnj-0001eb-6O
	for mharc-grub-devel@gnu.org; Thu, 14 Nov 2019 05:56:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:55000)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <tsoome@me.com>) id 1iVCng-0001bk-7b
 for grub-devel@gnu.org; Thu, 14 Nov 2019 05:56:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <tsoome@me.com>) id 1iVCne-0004yJ-MJ
 for grub-devel@gnu.org; Thu, 14 Nov 2019 05:56:32 -0500
Received: from pv50p00im-ztbu10011701.me.com ([17.58.6.53]:55641)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <tsoome@me.com>) id 1iVCne-0004wF-E0
 for grub-devel@gnu.org; Thu, 14 Nov 2019 05:56:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=me.com; s=1a1hai;
 t=1573728988; bh=Xko5L6Qdbfhmbr5debwrJn9uLEjHXXSmGMpsraXTqJc=;
 h=From:Content-Type:Subject:Date:To:Message-Id;
 b=GTQxI6HcwRnIGqzlBH4SiQMQDlFj5pEfp7fUHL3gkXManaZX4B7Pz1kVrcEqNjaUl
 6OhXA0XzPXq5s/obidCUvogfWM5Rdk20kiji2xP4ueGY4p3mPjz7lqI7sTK6eIaIL8
 mAd6xQML4pyShqozp4mqRaoQSZnYnntX7IDYy/awJI7WZ6DetK/aWx48Jnh8pPekjp
 rCdHczDrcPty1kkemv7g2d2XeizSGpwvk9DNLWjdBVUMdjMbNyKXA1x3+ogEiwrS5S
 ap89PInRIWzW5WY8/PSWgmPSuJUl5VtoX1ZTVBhDAqD2hfEgKPC4P9QX8prFUVjmup
 1PZvwjYbe8yzQ==
Received: from [192.168.150.41] (148-52-235-80.sta.estpak.ee [80.235.52.148])
 by pv50p00im-ztbu10011701.me.com (Postfix) with ESMTPSA id
 DF11E8A046D
 for <grub-devel@gnu.org>; Thu, 14 Nov 2019 10:56:27 +0000 (UTC)
From: Toomas Soome <tsoome@me.com>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (Mac OS X Mail 13.0 \(3601.0.10\))
Subject: Re: Transfering Data from GRUB to userspace?
Date: Thu, 14 Nov 2019 12:56:25 +0200
References: <20191028105820.GC11778@akamai.com>
 <20191028164613.tfklmvw3k7wxf46l@tomti.i.net-space.pl>
 <20191114102710.GA31359@lon-lp55b.london.corp.akamai.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20191114102710.GA31359@lon-lp55b.london.corp.akamai.com>
Message-Id: <FB21746A-ABE3-4C86-A7A5-E2D1B60C9E6D@me.com>
X-Mailer: Apple Mail (2.3601.0.10)
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:, ,
 definitions=2019-11-14_03:, , signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1011 mlxscore=0
 mlxlogscore=999 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.0.1-1908290000 definitions=main-1911140102
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 17.58.6.53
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
X-List-Received-Date: Thu, 14 Nov 2019 10:56:33 -0000



> On 14. Nov 2019, at 12:27, Max Tottenham via Grub-devel =
<grub-devel@gnu.org> wrote:
>=20
> On 10/28, Daniel Kiper wrote:
>> Hi Max,
>=20
> ...
>=20
>> Yeah, I think you are right. Additionally, please take a look at [1] =
and
>> especially at [2]. The series is about to commit and setup_indirect =
part
>> can be very useful for you. And I would like to see similar feature =
in the
>> Multiboot2 protocol [3].
>=20
> So it looks to me like setup_data is linux specific, which is fine for
> me, but would mean that the BSDs wouldn't be able to take advantage of
> some more generic bootloader <-> userspace interface (like a file in a
> ramdisk).
>=20


multiboot2 already does have modules mechanism, which is pretty generic =
because the identification can be done via module command line.

For example, for illumos we are providing boot loader environment =
variables as module (commandline) type=3Denvironment, console font as =
type=3Dconsole-font and so on.

rgds,
toomas


> I suppose for adding support to [3] the idea would be to define a new
> generic boot information structure.
>=20
> Maybe something like:
> Generic 64bit data blob:
>    +----------------------------------------------------+
> u32 | type =3D 22                                          |
> u32 | size =3D 28                                          |
> u64 | data_load_addr =3D <paddr of loaded data>            |
> u64 | data_len =3D <length of loaded data>                 |
> u32 | data_type =3D <Some ENUM>                            |
>    +----------------------------------------------------+
>=20
> =46rom reading the multiboot spec it doesn't sound like there is a
> requirement that the boot information data-structure have all it's
> associated structures be located in a contiguous region (unlike =
linux's
> setup_data).
>=20
> I think given the different possible approaches, I'll come up with
> a formal API that could have several providers (setup_indirect v.s. =
initramfs
> files, v.s. multiboot boot information structs), and provide an
> implementation based on setup_indirect.
>=20
> I think something like:
>=20
> struct grub_boot_data_t;
>=20
> struct grub_boot_data_t {
>    grub_addr_t addr;
>    uint64_t len;
>    grub_uint32_t type;
>    struct grub_boot_data_t* next;
> };
>=20
> struct grub_boot_data_provider_t {
> int (*supports) (void*);
> int (*setup) (void*, grub_boot_data_t*);
> struct grub_boot_data_provider_t *next;  =20
> }
>=20
> struct grub_boot_data_t* addl_data_head;
> struct grub_boot_data_provider *boot_data_providers;
>=20
> grub_boot_data_setup(void* ctx)  {
>    for (p: boot_data_providers) {
>        if (p->supports(ctx))
>            p->setup(ctx, addl_data_head);
>    }
> }
>=20
> grub_boot_data_register_provider() {
>=20
> }
>=20
> Where each backend would register a 'boot_data_provider', ctx would
> contain either a pointer to the kernel setup header/multiboot header,
> supports() would indicate whether this backend supports the loader =
used in
> ctx, and setup() would perform the actual business of setting up the
> correct structures etc.
>=20
>> Additionally, I think you can take a look at ACPI ERST and UEFI =
variables.
>> Both can be interesting for you and are used in Linux kernel by =
something
>> called pstore (in general "grep -Ir pstore Documentation" will show =
you
>> some interesting things, e.g. ramoops). Though this stuff is limited =
in size.
>=20
> I'm weary of this approach, at least in the UEFI case I'd be weary of
> writing to NVRAM backed EFI variables, as I'm pretty sure these NVRAM
> chips have pretty low write limits (1-10k write cycles) and are meant =
to
> be updated pretty infrequently.=20
>=20
> I wouldn't want to create an interface that developers might use
> thinking that it's fine to stick stuff in there on every boot, only to
> find out their NVRAM becomes a ROM after a couple of years.
>=20
>>=20
>> Daniel
>>=20
>> [1] https://lkml.org/lkml/2019/10/24/378
>> [2] https://lkml.org/lkml/2019/10/24/387
>> [3] https://www.gnu.org/software/grub/manual/multiboot2/
>=20
> --=20
> Max Tottenham       | mtottenh@akamai.com
> Senior Software Engineer, Server Platform Engineering
> /(* Akamai Technologies
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


