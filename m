Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iVCLY-0004pn-MK
	for mharc-grub-devel@gnu.org; Thu, 14 Nov 2019 05:27:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:47549)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <mtottenh@akamai.com>) id 1iVCLV-0004pP-7D
 for grub-devel@gnu.org; Thu, 14 Nov 2019 05:27:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <mtottenh@akamai.com>) id 1iVCLS-0006gI-SR
 for grub-devel@gnu.org; Thu, 14 Nov 2019 05:27:24 -0500
Received: from mx0b-00190b01.pphosted.com ([2620:100:9005:57f::1]:48412)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <mtottenh@akamai.com>) id 1iVCLS-0006er-DT
 for grub-devel@gnu.org; Thu, 14 Nov 2019 05:27:22 -0500
Received: from pps.filterd (m0050102.ppops.net [127.0.0.1])
 by m0050102.ppops.net-00190b01. (8.16.0.42/8.16.0.42) with SMTP id
 xAEAQWMs015061; Thu, 14 Nov 2019 10:27:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=akamai.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=jan2016.eng;
 bh=zSen3MjRgYYa4/z17uMpw4TzF+2vrlyTs63JNGztCkI=;
 b=eHG/v7Nj6qd+HdKPmwHQDW7gPi7wLFkCH3xaApptCd6utWTLHGjX8wWj30gfeo0TBCeV
 PHje4heLCjkVCZ5TZrhjexl4+ggRl4VZ7Tt2KlofmYli+5inbx4o0xzLaBPRqEHNO17E
 fpMkwIIFHDh8keIQpOnOY828FFUBnYNq/TevgFTh0EsliaUVbeKV++zQXNjgr8f1/56S
 2OiistU7jlUQhJ2C4FRZXf6y++pdd0sLFhPXJPMEMo+NomXJXZL/i8qfsSglT8USnS7j
 V504wvYtUZ+pm62IRjWFoMPrAPuR7fALksGWKPvH0g7x49mmBkQXusgMEXtxt0qoA+9Q og== 
Received: from prod-mail-ppoint1 (prod-mail-ppoint1.akamai.com [184.51.33.18]
 (may be forged))
 by m0050102.ppops.net-00190b01. with ESMTP id 2w5p79gx7a-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 14 Nov 2019 10:27:19 +0000
Received: from pps.filterd (prod-mail-ppoint1.akamai.com [127.0.0.1])
 by prod-mail-ppoint1.akamai.com (8.16.0.27/8.16.0.27) with SMTP id
 xAEAHNNE008936; Thu, 14 Nov 2019 05:27:18 -0500
Received: from email.msg.corp.akamai.com ([172.27.123.53])
 by prod-mail-ppoint1.akamai.com with ESMTP id 2w5sp0grjq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-SHA384 bits=256 verify=NOT);
 Thu, 14 Nov 2019 05:27:18 -0500
Received: from USMA1EX-CAS3.msg.corp.akamai.com (172.27.123.32) by
 usma1ex-dag1mb6.msg.corp.akamai.com (172.27.123.65) with Microsoft SMTP
 Server (TLS) id 15.0.1473.3; Thu, 14 Nov 2019 05:27:11 -0500
Received: from lon-lp55b.london.corp.akamai.com (172.29.67.77) by
 USMA1EX-CAS3.msg.corp.akamai.com (172.27.123.32) with Microsoft SMTP Server
 id 15.0.1473.3 via Frontend Transport; Thu, 14 Nov 2019 05:27:11 -0500
Received: by lon-lp55b.london.corp.akamai.com (Postfix, from userid 37336)
 id DFA60E041C; Thu, 14 Nov 2019 10:27:10 +0000 (GMT)
Date: Thu, 14 Nov 2019 10:27:10 +0000
From: Max Tottenham <mtottenh@akamai.com>
To: Daniel Kiper <dkiper@net-space.pl>
CC: Max Tottenham via Grub-devel <grub-devel@gnu.org>
Subject: Re: Transfering Data from GRUB to userspace?
Message-ID: <20191114102710.GA31359@lon-lp55b.london.corp.akamai.com>
References: <20191028105820.GC11778@akamai.com>
 <20191028164613.tfklmvw3k7wxf46l@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20191028164613.tfklmvw3k7wxf46l@tomti.i.net-space.pl>
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:, ,
 definitions=2019-11-14_01:, , signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1910280000 definitions=main-1911140095
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.95,18.0.572
 definitions=2019-11-14_01:2019-11-14,2019-11-14 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 priorityscore=1501
 spamscore=0 mlxscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0
 phishscore=0 clxscore=1015 mlxlogscore=999 suspectscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-1910280000
 definitions=main-1911140097
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 2620:100:9005:57f::1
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
X-List-Received-Date: Thu, 14 Nov 2019 10:27:27 -0000

On 10/28, Daniel Kiper wrote:
> Hi Max,

...

> Yeah, I think you are right. Additionally, please take a look at [1] and
> especially at [2]. The series is about to commit and setup_indirect part
> can be very useful for you. And I would like to see similar feature in the
> Multiboot2 protocol [3].

So it looks to me like setup_data is linux specific, which is fine for
me, but would mean that the BSDs wouldn't be able to take advantage of
some more generic bootloader <-> userspace interface (like a file in a
ramdisk).

I suppose for adding support to [3] the idea would be to define a new
generic boot information structure.

Maybe something like:

Generic 64bit data blob:
    +----------------------------------------------------+
u32 | type = 22                                          |
u32 | size = 28                                          |
u64 | data_load_addr = <paddr of loaded data>            |
u64 | data_len = <length of loaded data>                 |
u32 | data_type = <Some ENUM>                            |
    +----------------------------------------------------+

From reading the multiboot spec it doesn't sound like there is a
requirement that the boot information data-structure have all it's
associated structures be located in a contiguous region (unlike linux's
setup_data).

I think given the different possible approaches, I'll come up with
a formal API that could have several providers (setup_indirect v.s. initramfs
files, v.s. multiboot boot information structs), and provide an
implementation based on setup_indirect.

I think something like:

struct grub_boot_data_t;

struct grub_boot_data_t {
    grub_addr_t addr;
    uint64_t len;
    grub_uint32_t type;
    struct grub_boot_data_t* next;
};

struct grub_boot_data_provider_t {
 int (*supports) (void*);
 int (*setup) (void*, grub_boot_data_t*);
 struct grub_boot_data_provider_t *next;   
}

struct grub_boot_data_t* addl_data_head;
struct grub_boot_data_provider *boot_data_providers;

grub_boot_data_setup(void* ctx)  {
    for (p: boot_data_providers) {
        if (p->supports(ctx))
            p->setup(ctx, addl_data_head);
    }
}

grub_boot_data_register_provider() {

}

Where each backend would register a 'boot_data_provider', ctx would
contain either a pointer to the kernel setup header/multiboot header,
supports() would indicate whether this backend supports the loader used in
ctx, and setup() would perform the actual business of setting up the
correct structures etc.

> Additionally, I think you can take a look at ACPI ERST and UEFI variables.
> Both can be interesting for you and are used in Linux kernel by something
> called pstore (in general "grep -Ir pstore Documentation" will show you
> some interesting things, e.g. ramoops). Though this stuff is limited in size.

I'm weary of this approach, at least in the UEFI case I'd be weary of
writing to NVRAM backed EFI variables, as I'm pretty sure these NVRAM
chips have pretty low write limits (1-10k write cycles) and are meant to
be updated pretty infrequently. 

I wouldn't want to create an interface that developers might use
thinking that it's fine to stick stuff in there on every boot, only to
find out their NVRAM becomes a ROM after a couple of years.

> 
> Daniel
> 
> [1] https://lkml.org/lkml/2019/10/24/378
> [2] https://lkml.org/lkml/2019/10/24/387
> [3] https://www.gnu.org/software/grub/manual/multiboot2/

-- 
Max Tottenham       | mtottenh@akamai.com
Senior Software Engineer, Server Platform Engineering
/(* Akamai Technologies

